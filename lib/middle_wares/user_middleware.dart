import 'package:advance_flutter_getx/import_export.dart';
import 'package:advance_flutter_getx/services/shared_preference_services.dart';

class UserMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    bool isLogin = true;
    return !isLogin ? RouteSettings(name: Routes.loginRoute) : null;
  }
}
