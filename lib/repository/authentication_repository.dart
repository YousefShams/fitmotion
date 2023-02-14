import 'package:firebase_auth/firebase_auth.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../data/local_api.dart';
import '../data/remote_api.dart';
import '../shared/constants/database_keys.dart';


class AuthRepository {

  final userRepo = UserRepository(LocalApi(), RemoteApi());

  Future signUpUser(UserModel user)  async {
    try {

      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: user.email, password: user.password,);
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: user.email, password: user.password);

      await userRepo.saveCurrentUserInRemote(user.toDatabase());
      await userRepo.saveCurrentUserInLocal(user.toDatabase());

      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey, value: {DatabaseKeys.isSignedInUserKey: true});

      return null;
    }

    on FirebaseException catch(error) {
      Utils.showToastMessage(error.message);
      return error.message;
    }
  }

  Future loginUser({email, password}) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      final userJson = await userRepo.getCurrentUserFromRemote();
      await userRepo.saveCurrentUserInLocal(userJson.toDatabase());
      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey,
          value: {DatabaseKeys.isSignedInUserKey : true});
      return null;
    }

    on FirebaseAuthException catch (error) {
      Utils.showToastMessage(error.message);
      return error.message;
    }
  }

  Future logoutUser() async {
    try {
      await FirebaseAuth.instance.signOut();

      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey,
          value: {DatabaseKeys.isSignedInUserKey : false});

      return null;
    }

    on FirebaseAuthException catch (error) {
      Utils.showToastMessage(error.message);
      return error.message;
    }
  }

}