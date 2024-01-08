import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fitmotion/data/base/base_api.dart';

import '../../shared/constants/app_strings.dart';

class RemoteApi implements BaseApi {

  RemoteApi._internal();

  static final instance = RemoteApi._internal();

  factory RemoteApi() => instance;

  static final firestoreInstance = FirebaseFirestore.instance;

  final _timeoutDuration = const Duration(seconds: 20);

  final timeoutException = FirebaseException(plugin: "Connection Timeout", message: AppStrings.connectionError);


  @override
  Future<Map<String,dynamic>?> getData({databaseName, id}) async {
    try {
      final doc = await firestoreInstance.collection(databaseName).doc(id).get()
          .timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});
      return doc.data();
    }
    on FirebaseException {
      rethrow;
    }
  }


  Future updateData({required id, required key,required value, required databaseName}) async {
    try {
      await firestoreInstance.collection(databaseName).doc(id).update({key : value})
          // ignore: void_checks
          .timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});
    }

    on FirebaseException {
      rethrow;
    }
  }

  @override
  Future<List<Map<String,dynamic>>> getAllData(databaseName) async {
    try {
      final collection = await firestoreInstance.collection(databaseName).get()
          .timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});

      List<Map<String,dynamic>> data = [];
      final docs = collection.docs;

      for (var doc in docs) {
        data.add(doc.data());
      }

      return data;
    }

    on FirebaseException {
      rethrow;
    }
  }


  Future<List<DocumentSnapshot>> getAllDataOrderedLimited(dbName,
      String orderedBy, int limit, {bool descending = true, DocumentSnapshot? lastDocSnapshot}) async {
    try {
      Query query = firestoreInstance.collection(dbName)
          .orderBy(orderedBy, descending: true).limit(limit);

      if(lastDocSnapshot != null) {
        query = query.startAfterDocument(lastDocSnapshot);
      }

      final collection = await query.get().timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});

      return collection.docs;
    }

    on FirebaseException {
      rethrow;
    }
  }



  @override
  Future saveData({required id, required value, required databaseName}) async {
    try {
      await firestoreInstance.collection(databaseName).doc(id).set(value)
          // ignore: void_checks
          .timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});
    }

    on FirebaseException {
      rethrow;
    }
  }

  @override
  Future deleteData({required id, required databaseName, bool isTimed = true}) async {
    try {
      if(isTimed) {
        await firestoreInstance.collection(databaseName).doc(id).delete()
        // ignore: void_checks
            .timeout(_timeoutDuration, onTimeout: (){throw timeoutException;});
      }
      else {
        await firestoreInstance.collection(databaseName).doc(id).delete();
      }
    }

    on FirebaseException {
      rethrow;
    }
  }


}