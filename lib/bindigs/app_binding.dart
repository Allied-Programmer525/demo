import 'package:advance_flutter_getx/common_alert_dialog.dart';
import 'package:advance_flutter_getx/services/api_services.dart';
import 'package:advance_flutter_getx/services/shared_preference_services.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiServices());
    Get.put(CommonAlertDialog());
    Get.put(SharedPreferenceServices());
  }
}
