import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:onboarding/data/base_api.dart';

class RemoteApi implements BaseApi {


  @override
  Future<Map<String,dynamic>?> getData({collectionId, docId}) async {
    final doc = await FirebaseFirestore.instance.collection(collectionId).doc(docId).get();
    return doc.data();
  }

  @override
  Future saveAllData({collectionId, docId, json}) async {
    await FirebaseFirestore.instance.collection(collectionId).doc(docId).set(json);
  }


  @override
  Future saveData({collectionId, docId,key,value}) async {
    await FirebaseFirestore.instance.collection(collectionId).doc(docId).update({key : value});
  }


  Future<List<Map<String,dynamic>>> getAllData(collectionId) async {

    final collection = await FirebaseFirestore.instance.collection(collectionId).get();

    List<Map<String,dynamic>> data = [];
    final docs = collection.docs;

    for (var doc in docs) {
      data.add(doc.data());
    }

    return data;
  }
}