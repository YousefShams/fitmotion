
abstract class BaseApi {
  Future getData ({required databaseName, required id});
  Future getAllData(databaseName);
  Future saveData({required id,required Map<String,dynamic>  value, required databaseName});
  Future deleteData({required id, required databaseName});

}