import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../app_router.dart';
import '../../constants/dimens.dart';
import '../../models/userModel.dart';
import '../../providers/user_data_provider.dart';
import '../../theme/theme_extensions/app_button_theme.dart';
import '../../utils/app_focus_helper.dart';
import '../../widgets/public_master_layout/public_master_layout.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _userNameTextEditingController = TextEditingController();
  SingleValueDropDownController _selectRole = SingleValueDropDownController();
  final _emailTextEditingController = TextEditingController();
  final _passwordTextEditingController = TextEditingController();
  final _educationTextEditingController = TextEditingController();

  final _formKey = GlobalKey<FormBuilderState>();
  final _formData = FormData();
  bool loading = false;
  String? errorMessage;

  SingleValueDropDownController _selectDeparment =
      SingleValueDropDownController();

  String? selectedRole;
  String? selectedDepartment;
  var _isFormLoading = false;

  Future<void> _doRegisterAsync({
    required UserDataProvider userDataProvider,
    required void Function(String message) onSuccess,
    required void Function(String message) onError,
  }) async {
    AppFocusHelper.instance.requestUnfocus();

    if (_formKey.currentState?.validate() ?? false) {
      // Validation passed.
      _formKey.currentState!.save();

      setState(() => _isFormLoading = true);

      Future.delayed(const Duration(seconds: 1), () async {
        if (_formData.username == 'admin') {
          onError.call('This username is already taken.');
        } else {
          await userDataProvider.setUserDataAsync(
            username: 'Admin ABC',
            userProfileImageUrl: 'https://picsum.photos/id/1005/300/300',
          );

          onSuccess.call('Your account has been successfully created.');
        }

        setState(() => _isFormLoading = false);
      });
    }
  }

  void _onRegisterSuccess(BuildContext context, String message) {
    final dialog = AwesomeDialog(
      context: context,
      dialogType: DialogType.success,
      desc: message,
      width: kDialogWidth,
      btnOkText: "Login now!",
      // btnOkText: Lang.of(context).loginNow,
      btnOkOnPress: () => GoRouter.of(context).go(RouteUri.home),
    );

    dialog.show();
  }

  void _onRegisterError(BuildContext context, String message) {
    final dialog = AwesomeDialog(
      context: context,
      dialogType: DialogType.error,
      desc: message,
      width: kDialogWidth,
      btnOkText: 'OK',
      btnOkOnPress: () {},
    );

    dialog.show();
  }

  @override
  void dispose() {
    _passwordTextEditingController.dispose();
    _selectRole.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _selectRole = SingleValueDropDownController();
    super.initState();
  }

  FocusNode searchFocusNode = FocusNode();
  FocusNode textFieldFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    // final lang = Lang.of(context);
    final themeData = Theme.of(context);

    print("asdas${_selectRole.toString()}");

    return PublicMasterLayout(
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            padding: const EdgeInsets.only(
                top: kDefaultPadding * 1.0, bottom: kDefaultPadding * 1.0),
            constraints: const BoxConstraints(maxWidth: 500.0),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.all(kDefaultPadding),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: kDefaultPadding),
                      child: Image.asset(
                        'assets/images/app_logo.png',
                        height: 80.0,
                      ),
                    ),
                    Text(
                      "Wasil Welfare Trust Hospital",
                      style: themeData.textTheme.headlineMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(bottom: kDefaultPadding * 2.0),
                      child: Text(
                        // lang.registerANewAccount,
                        "Register a new account",
                        style: themeData.textTheme.titleMedium,
                      ),
                    ),
                    FormBuilder(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 1.5),
                            child: FormBuilderTextField(
                              name: 'username',
                              controller: _userNameTextEditingController,
                              decoration: const InputDecoration(
                                labelText: "Username",
                                hintText: "Username",
                                helperText:
                                    '* To test registration fail: admin',
                                border: OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              enableSuggestions: false,
                              validator: FormBuilderValidators.required(),
                              // onSaved: (value) =>
                              //     (_formData.username = value ?? ''),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 1.5),
                            child: DropDownTextField(
                              readOnly: false,
                              controller: _selectRole,
                              clearOption: false,
                              autovalidateMode: AutovalidateMode.always,
                              clearIconProperty:
                                  IconProperty(color: Colors.black),
                              dropDownItemCount: 4,
                              dropDownList: const [
                                DropDownValueModel(
                                    name: 'Doctor', value: "Doctor"),
                                DropDownValueModel(
                                    name: 'Receptionist',
                                    value: "Receptionist"),
                                DropDownValueModel(
                                    name: 'Pharmacist', value: "Pharmacist"),
                                DropDownValueModel(
                                    name: 'Lab Attendant',
                                    value: "Lab Attendant"),
                              ],
                              textFieldDecoration: const InputDecoration(
                                labelText: "Role",
                                hintText: "select Role",
                                border: const OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              onChanged: (value) {
                                setState(() {
                                  selectedRole = (value as DropDownValueModel)
                                      .value; // Store the selected value in selectedRole
                                  // selectedRole = value.toString(); // Store the selected value in selectedRole
                                  print("selectedRole$selectedRole");
                                });
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 1.5),
                            child: FormBuilderTextField(
                              name: 'email',
                              controller: _emailTextEditingController,

                              decoration: const InputDecoration(
                                labelText: "Email",
                                hintText: "Email",
                                border: const OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: FormBuilderValidators.required(),
                              // onSaved: (value) =>
                              //     (_formData.email = value ?? ''),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 1.5),
                            child: FormBuilderTextField(
                              name: 'password',

                              decoration: InputDecoration(
                                labelText: "Password",
                                hintText: "Password",
                                helperText: "* 6 - 18 characters",
                                border: const OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              enableSuggestions: false,
                              obscureText: true,
                              controller: _passwordTextEditingController,
                              validator: FormBuilderValidators.compose([
                                FormBuilderValidators.required(),
                                FormBuilderValidators.minLength(6),
                                FormBuilderValidators.maxLength(18),
                              ]),
                              // onSaved: (value) =>
                              //     (_formData.password = value ?? ''),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 2.0),
                            child: FormBuilderTextField(
                              name: 'retypePassword',
                              decoration: InputDecoration(
                                labelText: "Retype Password",
                                hintText: "Retype Password",
                                border: const OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              enableSuggestions: false,
                              obscureText: true,
                              validator: FormBuilderValidators.compose([
                                FormBuilderValidators.required(),
                                (value) {
                                  if (_passwordTextEditingController.text !=
                                      value) {
                                    return "Password not match.";
                                  }

                                  return null;
                                },
                              ]),
                            ),
                          ),
                          if (selectedRole == "Doctor")
                            Padding(
                              padding: const EdgeInsets.only(
                                  bottom: kDefaultPadding * 1.5),
                              child: DropDownTextField(
                                readOnly: false,
                                controller: _selectDeparment,
                                // clearOption: true,
                                autovalidateMode: AutovalidateMode.always,
                                clearIconProperty:
                                    IconProperty(color: Colors.black),
                                dropDownItemCount: 4,
                                dropDownList: const [
                                  DropDownValueModel(
                                      name: 'Neurology', value: "Neurology"),
                                  DropDownValueModel(
                                      name: 'Orthopedics',
                                      value: "Orthopedics"),
                                  DropDownValueModel(
                                      name: 'Gynaecology',
                                      value: "Gynaecology"),
                                  DropDownValueModel(
                                      name: 'Microbiology',
                                      value: "Microbiology"),
                                ],
                                textFieldDecoration: const InputDecoration(
                                  labelText: "Department",
                                  hintText: "select Department",
                                  border: const OutlineInputBorder(),
                                  floatingLabelBehavior:
                                      FloatingLabelBehavior.always,
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    selectedDepartment = (value
                                            as DropDownValueModel)
                                        .value; // Store the selected value in selectedRole
                                    // selectedRole = value.toString(); // Store the selected value in selectedRole
                                    print("selectedRole$selectedDepartment");
                                  });
                                },
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.only(
                                bottom: kDefaultPadding * 1.5),
                            child: FormBuilderTextField(
                              name: 'Education',
                              controller: _educationTextEditingController,

                              decoration: const InputDecoration(
                                labelText: "Education",
                                hintText: "education",
                                border: OutlineInputBorder(),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: FormBuilderValidators.required(),
                              // onSaved: (value) =>
                              //     (_formData.email = value ?? ''),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: kDefaultPadding),
                            child: SizedBox(
                              height: 40.0,
                              width: double.infinity,
                              child: ElevatedButton(
                                style: themeData
                                    .extension<AppButtonTheme>()!
                                    .primaryElevated,
                                onPressed: () {
                                  signUp(_emailTextEditingController.text,
                                      _passwordTextEditingController.text);
                                },
                                // onPressed: (
                                //     _isFormLoading
                                //     ? null
                                //     : () => _doRegisterAsync(
                                //           userDataProvider:
                                //               context.read<UserDataProvider>(),
                                //           onSuccess: (message) =>
                                //               _onRegisterSuccess(
                                //                   context, message),
                                //           onError: (message) =>
                                //               _onRegisterError(
                                //                   context, message),
                                //         )
                                // ),
                                child: Text("Register"),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 40.0,
                            width: double.infinity,
                            child: OutlinedButton(
                              style: themeData
                                  .extension<AppButtonTheme>()!
                                  .secondaryOutlined,
                              onPressed: () =>
                                  GoRouter.of(context).go(RouteUri.login),
                              child: Text("Back to Login"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signUp(String email, String password) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      try {
        await _auth
            .createUserWithEmailAndPassword(email: email, password: password)
            .then((value) => {postDetailsToFirestore()})
            .catchError((e) {
          var snackBar = SnackBar(content: Text("${e!.message}"));
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        });
        var snackBar =
            const SnackBar(content: Text("Account Creation was Successful!"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        // Navigator.push(context, MaterialPageRoute(builder: (context) => const DecideScreen()));
      } on FirebaseAuthException catch (error) {
        switch (error.code) {
          case "invalid-email":
            errorMessage = "Your email address appears to be malformed.";

            break;
          case "wrong-password":
            errorMessage = "Your password is wrong.";

            break;
          case "user-not-found":
            errorMessage = "User with this email doesn't exist.";

            break;
          case "user-disabled":
            errorMessage = "User with this email has been disabled.";

            break;
          case "too-many-requests":
            errorMessage = "Too many requests";

            break;
          case "operation-not-allowed":
            errorMessage = "Signing in with Email and Password is not enabled.";

            break;
          default:
            errorMessage = "An undefined Error happened.";
        }
        var snackBar = SnackBar(content: Text("$errorMessage"));
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }
  }

  postDetailsToFirestore() async {
    // calling our firestore
    // calling our user model
    // sedning these values

    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    User? user = _auth.currentUser;

    UserModel userModel = UserModel();
    setState(() {
      loading = false;
    });
    // writing all the values

    List emptyarray = [];
    userModel.Uid = user!.uid;
    userModel.username = _userNameTextEditingController.text;
    userModel.Role = selectedRole;
    userModel.email = _emailTextEditingController.text;
    userModel.password = _passwordTextEditingController.text;
    userModel.department = selectedDepartment;
    userModel.education = _educationTextEditingController.text;

    await firebaseFirestore
        .collection("users")
        .doc(user.uid)
        .set(userModel.toMap());

    var snackBar =
        const SnackBar(content: Text('Account created successfully :) '));
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}

class FormData {
  String username = '';
  String email = '';
  String password = '';
}
