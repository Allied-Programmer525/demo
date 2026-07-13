import 'package:advance_flutter_getx/services/user_api_service/user_api_service.dart';
import 'package:advance_flutter_getx/user/user_model.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  List<UserModel> userList = <UserModel>[].obs;
  RxBool isApiCall = false.obs;
  UserApiService _userApiService;

  UserController(this._userApiService);

  Future<void> getUserList() async {
    isApiCall.value = true;
    userList.clear();
    (await _userApiService.getUserList()).forEach(
      (value) => userList.add(UserModel.fromJson(value)),
    );
    isApiCall.value = false;
  }

  Future<bool> addUserUsingApi(name) async {
    var bool = await _userApiService.addUser(name);
    getUserList();
    return bool;
  }

  Future<bool> updateUserUsingApi(name, id) async {
    var bool = await _userApiService.updateUser(name, id);
    getUserList();
    return bool;
  }

  Future<bool> deleteUser(id, index) async {
    var bool = await _userApiService.deleteUser(id);
    userList.removeAt(index);
    return bool;
  }

  @override
  void onInit() {
    super.onInit();
    getUserList();
  }
}
