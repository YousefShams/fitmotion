import 'package:firebase_auth/firebase_auth.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../data/local/local_api.dart';
import '../data/network/remote_api.dart';
import '../shared/constants/database_keys.dart';


class AuthRepository {

  final userRepo = UserRepository(LocalApi(), RemoteApi());

  Future signUpUser(UserModel user)  async {
    try {

      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: user.email, password: user.password);
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: user.email, password: user.password);

      await userRepo.saveCurrentUserInRemote(user.toDatabase());
      await userRepo.saveCurrentUserInLocal(user.toDatabase());

      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey, value: {DatabaseKeys.isSignedInUserKey: true});
    }

    on FirebaseException {
      rethrow;
    }
  }

  Future loginUser({email, password}) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);

      userRepo.getCurrentUserFromRemote().then((userJson) async {
        await userRepo.saveCurrentUserInLocal(userJson!.toDatabase());
        userRepo.saveDataInLocal(
            dbName: DatabaseKeys.authBoxKey, value: {DatabaseKeys.isSignedInUserKey : true}
        );
      }).onError((error, stackTrace) async {
        await FirebaseAuth.instance.signOut();
        throw FirebaseException(plugin: "", message: error.toString());
      });

    }

    on FirebaseException {
      rethrow;
    }
  }

  Future logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();

      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey,
          value: {DatabaseKeys.isSignedInUserKey : false});

    }

    on FirebaseAuthException {
      rethrow;
    }
  }

}