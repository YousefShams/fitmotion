import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:onboarding/data/base_api.dart';

class RemoteApi implements BaseApi {

  RemoteApi._internal();

  static final instance = RemoteApi._internal();

  factory RemoteApi() => instance;

  static final firestoreInstance = FirebaseFirestore.instance;

  @override
  Future<Map<String,dynamic>?> getData({databaseName, id}) async {
    final doc = await firestoreInstance.collection(databaseName).doc(id).get();
    return doc.data();
  }


  Future updateData({required id, required key,required value, required databaseName}) async {
    await firestoreInstance.collection(databaseName).doc(id).update({key : value});
  }

  @override
  Future<List<Map<String,dynamic>>> getAllData(databaseName) async {

    final collection = await firestoreInstance.collection(databaseName).get();

    List<Map<String,dynamic>> data = [];
    final docs = collection.docs;

    for (var doc in docs) {
      data.add(doc.data());
    }

    return data;
  }

  @override
  Future saveData({required id, required value, required databaseName}) async {
    await firestoreInstance.collection(databaseName).doc(id).set(value);
  }


}