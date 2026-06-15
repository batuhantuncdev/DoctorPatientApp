import 'User.dart';
import 'dart:convert';

LogOutResponseModel logOutResponseModel(String str) =>
    LogOutResponseModel.fromJson(json.decode(str));

class LogOutResponseModel {
  LogOutResponseModel({
    required this.message,
    required this.user,
  });
  late final String message;
  late final User? user;

  LogOutResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['user'] = user!.toJson();
    return _data;
  }
}

class User {
  User({
    required this.id,
    required this.username,
    required this.password,
    required this.registeredtime,
    required this.usertype,
    required this.isonline,
    required this.lastlogin,
  });
  late final String id;
  late final String username;
  late final String password;
  late final String registeredtime;
  late final String usertype;
  late final int isonline;
  late final String lastlogin;

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    password = json['password'];
    registeredtime = json['registeredtime'];
    usertype = json['usertype'];
    isonline = json['isonline'];
    lastlogin = json['lastlogin'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['id'] = id;
    _data['username'] = username;
    _data['password'] = password;
    _data['registeredtime'] = registeredtime;
    _data['usertype'] = usertype;
    _data['isonline'] = isonline;
    _data['lastlogin'] = lastlogin;
    return _data;
  }
}
