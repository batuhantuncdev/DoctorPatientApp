import 'dart:convert';

DoctorResponseModel doctorResponseModel(String str) =>
    DoctorResponseModel.fromJson(json.decode(str));

class DoctorResponseModel {
  DoctorResponseModel({
    required this.message,
    required this.result,
  });
  late final String message;
  late final List<Result> result;

  DoctorResponseModel.fromJson(Map<String, dynamic> json) {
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
    required this.username,
    required this.userId,
    required this.departmentId,
    required this.usertype,
    required this.gender,
    required this.expertness,
    required this.fullname,
    required this.departmentName,
    required this.isOnline,
  });
  late final String id;
  late final String username;
  late final String userId;
  late final String departmentId;
  late final String usertype;
  late final String gender;
  late final String expertness;
  late final String fullname;
  late final String departmentName;
  late final int isOnline;

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    userId = json['userId'];
    departmentId = json['departmentId'];
    usertype = json['usertype'];
    gender = json['gender'];
    expertness = json['expertness'];
    fullname = json['fullname'];
    departmentName = json['departmentName'];
    isOnline = json['isOnline'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['username'] = username;
    _data['userId'] = userId;
    _data['departmentId'] = departmentId;
    _data['usertype'] = usertype;
    _data['gender'] = gender;
    _data['expertness'] = expertness;
    _data['fullname'] = fullname;
    _data['departmentName'] = departmentName;
    _data['isOnline'] = isOnline;
    return _data;
  }
}
