import 'package:advance_flutter_getx/services/user_api_service/user_api_service.dart';
import 'package:advance_flutter_getx/user/user_controller.dart';
import 'package:get/get.dart';

class UserBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserApiService(Get.find()));
    Get.lazyPut(() => UserController(Get.find()));
  }
}
