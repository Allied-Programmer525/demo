import 'dart:convert';

import 'package:advance_flutter_getx/services/api_services.dart';

import '../../user/user_model.dart';
import '../../utils/string_const.dart';

class UserApiService {
  ApiServices apiServices;

  UserApiService(this.apiServices);

  Future<dynamic> getUserList() async {
    var response = await apiServices.get(
      baseURL + endPointUser,
    );
    return jsonDecode(response.body);
  }

  Future<bool> addUser(name) async {
    var response = await apiServices.post(
      baseURL + endPointUser,
      parameters: UserModel(name: name).toJson(),
    );
    if (response.statusCode == 201) {
      return true;
    }
    return false;
  }

  Future<bool> updateUser(name, id) async {
    var response = await apiServices.put(
      "$baseURL$endPointUser/$id",
      parameters: UserModel(name: name).toJson(),
    );
    if (response.statusCode == 201) {
      return true;
    }
    return false;
  }

  Future<bool> deleteUser(id) async {
    var response = await apiServices.delete(
      "$baseURL$endPointUser/$id",
    );
    if (response.statusCode == 201) {
      return true;
    }
    return false;
  }
}
