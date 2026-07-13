import 'package:advance_flutter_getx/common_alert_dialog.dart';
import 'package:advance_flutter_getx/import_export.dart';
import 'package:advance_flutter_getx/user/user_controller.dart';

class UserListView extends StatelessWidget {
  UserListView({super.key});

  final UserController _userController = Get.find();
  CommonAlertDialog alertDialog = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User List'),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(Routes.addUserRoute);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Obx(() {
        return ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () {
                Get.toNamed(
                  Routes.addUserRoute,
                  arguments:
                      _userController.userList[index],
                );
              },
              title: Text(
                _userController.userList[index].name
                    .toString(),
              ),
              trailing: IconButton(
                onPressed: () async {
                  alertDialog.showCommonAlert(
                    title: 'Delete!',
                    alertMsg:
                        'Are you sure want to delete this user?',
                    yesText: 'Yes',
                    noText: 'No',
                    onYesClick: () async {
                      await _userController.deleteUser(
                        _userController.userList[index].id,
                        index,
                      );
                    },
                  );
                },
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            );
          },
          itemCount: _userController.userList.length,
        );
      }),
    );
  }
}
