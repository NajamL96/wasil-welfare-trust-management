import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_asset_picker/form_builder_asset_picker.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app_router.dart';
import '../../../constants/dimens.dart';
import '../../../models/AddPatientModel.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';



class EditPatientScreen extends StatefulWidget {
  final docid;

  const EditPatientScreen({super.key, required this.docid});

  @override
  State<EditPatientScreen> createState() => _EditPatientScreenState();
}

class _EditPatientScreenState extends State<EditPatientScreen> {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _formKey = GlobalKey<FormBuilderState>();
  String? FileNameTem = "";
  String FileUrl = '';
  bool load = false;
  bool? isLoading = false;

  final TextEditingController patientNameTextEditingController =
      TextEditingController();
  final TextEditingController patientCNICTextEditingController =
      TextEditingController();
  final TextEditingController patientAgeTextEditingController =
      TextEditingController();
  final TextEditingController patientMobileTextEditingController =
      TextEditingController();
  final TextEditingController patientAddressTextEditingController =
      TextEditingController();
  final TextEditingController patientInitialConditionTextEditingController =
      TextEditingController();
  final TextEditingController patientSugerStatusTextEditingController =
      TextEditingController();
  final TextEditingController _birthDatePickerController =
      TextEditingController();
  final TextEditingController _fileNamePickerController =
      TextEditingController();

  final TextEditingController fileName = TextEditingController();

  String? patientCategory;

  String? patientGender;
  String? patientMarriedStatus;
  String? patientBloodType;

  List<String> categoryList = [
    "Deserving",
    "Half Payment",
    "Self",
  ];
  List genderList = [
    "Male",
    "FeMale",
    "Transgender",
  ];
  List maritalStatusList = [
    "Single",
    "Married",
    "Widowed",
    "Divorced",
  ];
  List bloodGroupList = [
    "A+",
    "A-",
    "B+",
    "B-",
    "O+",
    "O-",
    "AB+",
    "AB-",
  ];

  String? username;
  String? Role;
  String? userID;

  @override
  void initState() {
    print("EditPatientScreen${widget.docid}");
    userID = _auth.currentUser!.uid;
    _fetchUserData();
    super.initState();
  }

  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance
          .collection('Patients')
          .doc(widget.docid)
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            patientNameTextEditingController.text = ds.data()?['PatientName'];
            patientCNICTextEditingController.text = ds.data()?['PatientCnic'];
            patientCategory = ds.data()?['PatientCategory'];
            _birthDatePickerController.text = ds.data()?['PatientDOB'];
            patientGender = ds.data()?['PatientGender'];
            patientAgeTextEditingController.text = ds.data()?['PatientAge'];
            patientMobileTextEditingController.text =
                ds.data()?['PatientMobileNo'];
            patientAddressTextEditingController.text =
                ds.data()?['PatientAddress'];
            patientSugerStatusTextEditingController.text =
                ds.data()?['PatientSugerInfacted'];
            patientInitialConditionTextEditingController.text =
                ds.data()?['PatientInitialCondition'];
            patientMarriedStatus = ds.data()?['PatientMaritalStatus'];
            patientBloodType = ds.data()?['PatientBloodGroup'];
            String url = ds.data()?['PatientProfileImageUrl'];

            isLoading = false;

            setState(() {
              Uri uri = Uri.parse(url);
              String decodedPath =
                  Uri.decodeComponent(uri.path); // Decode the path

              FileNameTem = decodedPath.split('/').last;

              _fileNamePickerController.text = FileNameTem.toString();
            });
            print("patientCategory$patientCategory");
            print("url$url");
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    print("FileNameTem$FileNameTem");

    print(
        "patientCategory: $patientCategory"); // Print to see if it's the expected value

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Edit Patient",
              style: themeData.textTheme.headlineMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const CardHeader(
                    title: "Basic Information",
                    showDivider: true,
                  ),
                  CardBody(
                    child: FormBuilder(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //patient name
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.13,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Text(
                                    "Patient Name",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                          color: Colors.black,
                                        ),
                                    textAlign: TextAlign.end,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 50),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.45,
                                child: FormBuilderTextField(
                                  name: 'patientName',
                                  controller: patientNameTextEditingController,
                                  decoration: const InputDecoration(
                                    labelText: "Patient Name",
                                    hintText: "Patient Name",
                                    border: OutlineInputBorder(),
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.always,
                                  ),
                                  enableSuggestions: false,
                                  validator: FormBuilderValidators.required(),
                                  onSaved: (value) => (),
                                ),
                              ),
                            ],
                          ),
                          //Cnic
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "CNIC",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'patientCnic',
                                    controller:
                                        patientCNICTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "CNIC",
                                      hintText: "CNIC",
                                      helperText:
                                          '* your CNIC is your patient ID',
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Patient Category
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Category",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: patientCategory != null
                                      ? FormBuilderDropdown(
                                          name: 'Category',
                                          decoration: const InputDecoration(
                                            labelText: "Category",
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          focusColor: Colors.transparent,
                                          initialValue: patientCategory,
                                          onChanged: (val) {
                                            setState(() {
                                              patientCategory = val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: categoryList
                                              .map((e) => DropdownMenuItem(
                                                  value: e, child: Text(e)))
                                              .toList(),
                                        )
                                      : Text("Select Category"),
                                )
                              ],
                            ),
                          ),
                          //Birth Date
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Date of Birth",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'selectDateOfBirth',
                                    controller: _birthDatePickerController,
                                    decoration: const InputDecoration(
                                      labelText: "Date of Birth",
                                      hintText: "Date of Birth",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                    onTap: () {
                                      datePicket();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Gender
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Gender",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: patientGender != null
                                      ? FormBuilderDropdown(
                                          name: 'Gender',
                                          decoration: const InputDecoration(
                                            labelText: 'Gender',
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          initialValue: patientGender,
                                          focusColor: Colors.transparent,
                                          // hint: const Text('Select'),
                                          onChanged: (val) {
                                            setState(() {
                                              patientGender = val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: genderList
                                              .map((e) => DropdownMenuItem(
                                                  value: e, child: Text(e)))
                                              .toList(),
                                        )
                                      : Text("Select Gender"),
                                ),
                              ],
                            ),
                          ),
                          //Age
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Age",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'patientAge',
                                    controller: patientAgeTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Age",
                                      hintText: "enter your age",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Mobile Number
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Mobile No.",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'mobileNumber',
                                    controller:
                                        patientMobileTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Mobile Number",
                                      hintText: "Mobile Number",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Address
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Address",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  // height:
                                  //     MediaQuery.of(context).size.height * 0.25,
                                  child: FormBuilderTextField(
                                    name: 'addressPatient',
                                    controller:
                                        patientAddressTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Patient Address",
                                      hintText: "Patient Address",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    maxLines: 3,
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Marital Status
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Marital Status",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: patientMarriedStatus != null
                                      ? FormBuilderDropdown(
                                          name: 'patientMaritalStatus',
                                          decoration: const InputDecoration(
                                            labelText: 'Marital Status',
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          initialValue: patientMarriedStatus,
                                          focusColor: Colors.transparent,
                                          onChanged: (val) {
                                            setState(() {
                                              patientMarriedStatus =
                                                  val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: maritalStatusList
                                              .map((e) => DropdownMenuItem(
                                                  value: e, child: Text(e)))
                                              .toList(),
                                        )
                                      : Text("Select Married Status"),
                                ),
                              ],
                            ),
                          ),
                          //Upload Picture
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Upload Picture",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.15,
                                  height:
                                      MediaQuery.of(context).size.height * 0.06,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      await PickFile(height, width);
                                    },
                                    style: themeData
                                        .extension<AppButtonTheme>()!
                                        .infoElevated,
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('Choose file'),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                FileNameTem == ""
                                    ? SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.3,
                                        child: FormBuilderTextField(
                                          name: 'chooseFile',
                                          decoration: const InputDecoration(
                                            hintText: "No file Chosen",
                                            border: OutlineInputBorder(),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.always,
                                          ),
                                          enableSuggestions: false,
                                          validator:
                                              FormBuilderValidators.required(),
                                          onSaved: (value) => (),
                                        ),
                                      )
                                    : SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.3,
                                        child: FormBuilderTextField(
                                          name: 'chooseFile',
                                          controller: _fileNamePickerController,
                                          decoration: const InputDecoration(
                                            hintText: "No file Chosen",
                                            border: OutlineInputBorder(),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.always,
                                          ),
                                          enableSuggestions: false,
                                          validator:
                                              FormBuilderValidators.required(),
                                          onSaved: (value) => (),
                                        ),
                                      ),
                              ],
                            ),
                          ),
                          // Blood Group
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Blood Group",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: patientBloodType != null
                                      ? FormBuilderDropdown(
                                          name: 'patientBloodType',
                                          decoration: const InputDecoration(
                                            labelText: 'Blood Group',
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          initialValue: patientBloodType,
                                          focusColor: Colors.transparent,
                                          onChanged: (val) {
                                            setState(() {
                                              patientBloodType = val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: bloodGroupList
                                              .map((e) => DropdownMenuItem(
                                                  value: e, child: Text(e)))
                                              .toList(),
                                        )
                                      : Text("Select Blood Type"),
                                ),
                              ],
                            ),
                          ),
                          // Sugger level
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Family Disease",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'patientFamilyDisease',
                                    controller:
                                        patientSugerStatusTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Family Disease",
                                      hintText: "any family disease",
                                      helperText:
                                          'if patient have some type of family disease *sugar, blood pressure....',
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Injury/Condition
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Injury/Condition",
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(
                                            color: Colors.black,
                                          ),
                                      textAlign: TextAlign.end,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 50),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.45,
                                  child: FormBuilderTextField(
                                    name: 'injuryCondition',
                                    controller:
                                        patientInitialConditionTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Injury/Condition",
                                      hintText: "Injury/Condition",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(kDefaultPadding),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.15,
                            height: MediaQuery.of(context).size.height * 0.05,
                            child: ElevatedButton(
                              onPressed: () async {
                                await postDetailsToFirestore();
                              },
                              style: themeData
                                  .extension<AppButtonTheme>()!
                                  .primaryElevated,
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Update'),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 50),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.15,
                            height: MediaQuery.of(context).size.height * 0.05,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              style: themeData
                                  .extension<AppButtonTheme>()!
                                  .secondaryElevated,
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Cancel'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void datePicket() async {
    DateTime? pickedDate = await showDatePicker(
        context: this.context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1950),
        //DateTime.now() - not to allow to choose before today.
        lastDate: DateTime(2100));

    if (pickedDate != null) {
      print(pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
      String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
      print(
          formattedDate); //formatted date output using intl package =>  2021-03-16
      setState(() {
        _birthDatePickerController.text =
            formattedDate; //set output date to TextField value.
      });
    } else {}
  }

  Future PickFile(height, width) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      Uint8List? file = result.files.first.bytes;
      String fileName = result.files.first.name;
      final ref = FirebaseStorage.instance.ref().child("files/$fileName");
      UploadTask task = ref.putData(file!);
      await task.whenComplete(() => null);
      String fiUrl = await ref.getDownloadURL();

      setState(() {
        // FileUrl = fiUrl;
        FileNameTem = fileName;
        _fileNamePickerController.text = FileNameTem.toString();
        // print('outside$fiUrl');
        print("1231$FileNameTem");
        load = false;
      });
    }

    print('filename$FileNameTem');
    print(FileUrl);
  }

  Future postDetailsToFirestore() async {
    // calling our firestore
    // calling our user model
    // sedning these values
    if (_formKey.currentState!.validate()) {
      try {
        User? user = await _auth.currentUser;

        AddPatientModel patientModel = AddPatientModel();

        // writing all the values

        patientModel.PatientName = patientNameTextEditingController.text.trim();
        patientModel.uid = user!.uid;
        patientModel.PatientCnic = patientCNICTextEditingController.text.trim();
        patientModel.PatientCategory = patientCategory;
        patientModel.PatientGender = patientGender;
        patientModel.PatientBloodGroup = patientBloodType;
        patientModel.PatientAge = patientAgeTextEditingController.text.trim();
        patientModel.PatientInitialCondition =
            patientInitialConditionTextEditingController.text.trim();
        patientModel.PatientSugerInfacted =
            patientSugerStatusTextEditingController.text.trim();
        patientModel.PatientMaritalStatus = patientMarriedStatus;
        patientModel.PatientAddress =
            patientAddressTextEditingController.text.trim();
        patientModel.PatientDOB = _birthDatePickerController.text.trim();
        patientModel.PatientMobileNo =
            patientMobileTextEditingController.text.trim();
        if (FileUrl != null) {
          patientModel.PatientProfileImageUrl = FileUrl;
        } else {
          patientModel.PatientProfileImageUrl = null;
        }
        patientModel.PatientProfileImageUrl = FileUrl;

        print(FileUrl);

        print('object${patientModel.toMap()}');

        await firebaseFirestore
            .collection("Patients")
            .doc(widget.docid)
            .update(patientModel.toMap());

        GoRouter.of(context).go(RouteUri.allPatients);

        // Get.toNamed('Dashboard');
      } catch (e) {
        print(e);
      }
    }
  }
}
