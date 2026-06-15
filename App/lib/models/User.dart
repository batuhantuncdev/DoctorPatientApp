class User {
  User({
    required this.id,
    required this.username,
    required this.password,
    required this.registeredtime,
    required this.usertype,
    required this.isonline,
    this.lastlogin,
  });
  late final String id;
  late final String username;
  late final String password;
  late final String registeredtime;
  late final String usertype;
  late final int isonline;
  late final Null lastlogin;

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    password = json['password'];
    registeredtime = json['registeredtime'];
    usertype = json['usertype'];
    isonline = json['isonline'];
    lastlogin = null;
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
