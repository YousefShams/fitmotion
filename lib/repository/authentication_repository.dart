import 'package:firebase_auth/firebase_auth.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import '../data/local/local_api.dart';
import '../data/network/remote_api.dart';
import '../shared/constants/database_keys.dart';


class AuthRepository {

  final userRepo = UserRepository(LocalApi(), RemoteApi());

  Future signUpUser(UserModel user, String password)  async {

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: user.email, password: password);
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: user.email, password: password);
      await userRepo.saveCurrentUserInRemote(user.toDatabase());
      await userRepo.saveCurrentUserInLocal(user.toDatabase());
      await userRepo.saveDataInLocal(dbName: DBKeys.authBoxKey, value: {DBKeys.isSignedInUserKey: true});
    }

    on FirebaseException {
      rethrow;
    }

    on Exception {
      rethrow;
    }
  }

  Future loginUser({email, password}) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);

      final userJson = await userRepo.getCurrentUserFromRemote();
      await userRepo.saveCurrentUserInLocal(userJson!.toDatabase());
      await userRepo.saveDataInLocal(
          dbName: DBKeys.authBoxKey, value: {DBKeys.isSignedInUserKey : true}
      );

    }

    on FirebaseException {
      rethrow;
    }
  }

  Future logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();

      userRepo.saveDataInLocal(dbName: DBKeys.authBoxKey,
          value: {DBKeys.isSignedInUserKey : false});

    }

    on FirebaseAuthException {
      rethrow;
    }
  }

}