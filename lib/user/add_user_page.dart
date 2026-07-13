import 'package:advance_flutter_getx/import_export.dart';
import 'package:advance_flutter_getx/user/user_controller.dart';
import 'package:advance_flutter_getx/user/user_model.dart';

class AddUserPage extends StatefulWidget {
  AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  GlobalKey<FormState> formKey = GlobalKey();

  final UserController _userController = Get.find();

  TextEditingController nameController =
      TextEditingController();

  final UserModel? _model = Get.arguments;

  @override
  void initState() {
    super.initState();
    if (_model != null) {
      nameController.text = _model.name.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add User')),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                hintText: 'Enter User Name',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_model == null) {
                  await _userController.addUserUsingApi(
                    nameController.text.toString(),
                  );
                } else {
                  await _userController.updateUserUsingApi(
                    nameController.text.toString(),
                    _model.id,
                  );
                }
                Get.back(result: true);
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
