import 'package:onboarding/data/response/response_status.dart';

class ApiResponse<T> {

 final T? data;
 final ResponseStatus status;
 final String? message;

 ApiResponse(this.data, {this.status = ResponseStatus.loading, this.message});

 ApiResponse.loading({this.data, this.message}) : status = ResponseStatus.loading;
 ApiResponse.success({this.data, this.message}) : status = ResponseStatus.success;
 ApiResponse.error({this.data, this.message}) : status = ResponseStatus.error;

 @override
 String toString() {
  return "Status : $status \n Message : $message \n Data: $data" ;
 }
}