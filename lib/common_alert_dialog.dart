import 'package:advance_flutter_getx/import_export.dart';
import 'package:flutter/cupertino.dart';

class CommonAlertDialog {
  void showCommonAlert({
    required title,
    required alertMsg,
    required yesText,
    required noText,
    required Function onYesClick,
  }) {
    showDialog(
      context: Get.context!,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text(title),
          content: Text(
            alertMsg,
            style: TextStyle(fontSize: 24),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
                onYesClick();
              },
              child: Text(yesText),
            ),
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(noText),
            ),
          ],
        );
      },
    );
  }
}
