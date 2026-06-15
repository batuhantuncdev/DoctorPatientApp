import 'User.dart';
import 'dart:convert';

PatientListResponseModel patientListResponseModel(String str) =>
    PatientListResponseModel.fromJson(json.decode(str));

class PatientListResponseModel {
  PatientListResponseModel({
    required this.message,
    required this.result,
  });
  late final String message;
  late final List<Result> result;

  PatientListResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    result = List.from(json['result']).map((e) => Result.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['result'] = result.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Result {
  Result({
    required this.id,
    required this.userId,
    required this.username,
    required this.usertype,
    required this.gender,
    required this.fullname,
    required this.isOnline,
  });
  late final String id;
  late final String userId;
  late final String username;
  late final String usertype;
  late final String gender;
  late final String fullname;
  late final int isOnline;

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    username = json['username'];
    usertype = json['usertype'];
    gender = json['gender'];
    fullname = json['fullname'];
    isOnline = json['isOnline'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['userId'] = userId;
    _data['username'] = username;
    _data['usertype'] = usertype;
    _data['gender'] = gender;
    _data['fullname'] = fullname;
    _data['isOnline'] = isOnline;
    return _data;
  }
}
