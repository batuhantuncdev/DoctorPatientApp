class SignUpRequestModel {
  SignUpRequestModel({
    required this.username,
    required this.password,
    required this.passwordRepeat,
    required this.userType,
  });
  late final String username;
  late final String password;
  late final String passwordRepeat;
  late final String userType;

  SignUpRequestModel.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    password = json['password'];
    passwordRepeat = json['passwordRepeat'];
    userType = json['userType'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['username'] = username;
    _data['password'] = password;
    _data['passwordRepeat'] = passwordRepeat;
    _data['userType'] = userType;
    return _data;
  }
}
