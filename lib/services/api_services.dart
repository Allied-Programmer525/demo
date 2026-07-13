import 'package:advance_flutter_getx/custom_widget/circular_progress_indicator.dart';
import 'package:advance_flutter_getx/import_export.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  CircleProgressIndicator indicator =
      CircleProgressIndicator();

  Future<http.Response> get(
    String URL, {
    Map<String, dynamic>? parameters,
    Map<String, dynamic>? headers,
  }) async {
    indicator.showCicularProgressIndicator();
    http.Response res = await http.get(Uri.parse(URL));
    indicator.dismissProgressDialog();
    return res;
  }

  Future<http.Response> post(
    String URL, {
    required Map<String, dynamic>? parameters,
  }) async {
    indicator.showCicularProgressIndicator();
    http.Response res = await http.post(
      Uri.parse(URL),
      body: parameters,
    );
    indicator.dismissProgressDialog();
    return res;
  }

  Future<http.Response> put(
    String URL, {
    required Map<String, dynamic>? parameters,
    Map<String, dynamic>? headers,
  }) async {
    indicator.showCicularProgressIndicator();
    http.Response res = await http.put(
      Uri.parse(URL),
      body: parameters,
    );
    indicator.dismissProgressDialog();
    return res;
  }

  Future<http.Response> delete(
    String URL, {
    Map<String, dynamic>? parameters,
    Map<String, dynamic>? headers,
  }) async {
    indicator.showCicularProgressIndicator();
    http.Response res = await http.delete(Uri.parse(URL));
    indicator.dismissProgressDialog();
    return res;
  }
}
