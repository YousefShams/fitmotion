import 'package:encrypt/encrypt.dart';

class EncryptionRepository {

  static final _key = Key.fromUtf8('my32lengthsupersecretnooneknows1');
  static final iv = IV.fromLength(16);

  static String encryptPassword(String password) {
    final encrypter = Encrypter(AES(_key));
    final encrypted = encrypter.encrypt(password, iv: iv);
    return encrypted.base64;
  }

  static String decryptPassword(String encryptedPassword) {
    final encrypter = Encrypter(AES(_key));
    final decrypted = encrypter.decrypt64(encryptedPassword, iv: iv);
    return decrypted;
  }

}