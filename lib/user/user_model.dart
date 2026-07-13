import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  UserModel({
    String? name,
    String? dob,
    String? email,
    String? mobileNo,
    String? gender,
    String? id,
  }) {
    _name = name;
    _dob = dob;
    _email = email;
    _mobileNo = mobileNo;
    _gender = gender;
    _id = id;
  }

  UserModel.fromJson(dynamic json) {
    _name = json['name'];
    _dob = json['Dob'];
    _email = json['Email'];
    _mobileNo = json['MobileNo'];
    _gender = json['Gender'];
    _id = json['id'];
  }

  String? _name;
  String? _dob;
  String? _email;
  String? _mobileNo;
  String? _gender;
  String? _id;

  UserModel copyWith({
    String? name,
    String? dob,
    String? email,
    String? mobileNo,
    String? gender,
    String? id,
  }) => UserModel(
    name: name ?? _name,
    dob: dob ?? _dob,
    email: email ?? _email,
    mobileNo: mobileNo ?? _mobileNo,
    gender: gender ?? _gender,
    id: id ?? _id,
  );

  String? get name => _name;

  String? get dob => _dob;

  String? get email => _email;

  String? get mobileNo => _mobileNo;

  String? get gender => _gender;

  String? get id => _id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    if (_dob != null) map['Dob'] = _dob;
    if (_email != null) map['Email'] = _email;
    if (_mobileNo != null) map['MobileNo'] = _mobileNo;
    if (_gender != null) map['Gender'] = _gender;
    if (_id != null) map['id'] = _id;
    return map;
  }
}
