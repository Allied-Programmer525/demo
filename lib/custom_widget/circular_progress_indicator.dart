import 'package:advance_flutter_getx/import_export.dart';

class CircleProgressIndicator {
  void showCicularProgressIndicator() {
    WidgetsBinding.instance.addPostFrameCallback((
      timeStamp,
    ) {
      showDialog(
        context: Get.context!,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.transparent,
            content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: CircularProgressIndicator(
                    padding: EdgeInsets.all(20),
                    color: Colors.grey,
                  ),
                ),
                Text(
                  'Please wait.',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  void dismissProgressDialog() {
    Get.back();
  }
}
