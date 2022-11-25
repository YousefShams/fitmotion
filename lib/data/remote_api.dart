import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:onboarding/data/base_api.dart';

class RemoteApi extends BaseApi {


  @override
  Future<Map<String,dynamic>?> getData({collectionId, docId}) async {
    final doc = await FirebaseFirestore.instance.collection(collectionId).doc(docId).get();
    debugPrint(doc.data().toString());
    return doc.data();
  }

  @override
  Future postData({collectionId, docId, json}) async {
    await FirebaseFirestore.instance.collection(collectionId).doc(docId).set(json);
  }


  @override
  Future updateData({collectionId, docId,key,value}) async {
    await FirebaseFirestore.instance.collection(collectionId).doc(docId).update({key : value});
  }


  Future<List<Map<String,dynamic>>> getAllData(collectionId) async {
    final collection = await FirebaseFirestore.instance.collection(collectionId).get();
    List<Map<String,dynamic>> data = [];
    for (var doc in collection.docs) {
      data.add(doc.data());
    }
    return data;
  }
}