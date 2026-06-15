import 'dart:convert';

SignUpResponseModel signUpResponseModel(String str) =>
    SignUpResponseModel.fromJson(json.decode(str));

class SignUpResponseModel {
  SignUpResponseModel({
    required this.message,
  });
  late final String message;

  SignUpResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    return _data;
  }
}
