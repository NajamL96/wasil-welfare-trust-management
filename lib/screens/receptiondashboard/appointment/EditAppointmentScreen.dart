import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app_router.dart';
import '../../../constants/dimens.dart';
import '../../../models/BookAppointmentModel.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';


class EditAppointmentScreen extends StatefulWidget {
  final docid;

  const EditAppointmentScreen({super.key, required this.docid});

  @override
  State<EditAppointmentScreen> createState() => _EditAppointmentScreenState();
}

class _EditAppointmentScreenState extends State<EditAppointmentScreen> {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _formKey = GlobalKey<FormBuilderState>();
  final TextEditingController patientNameTextEditingController =
      TextEditingController();
  final TextEditingController patientCNICTextEditingController =
      TextEditingController();
  final TextEditingController patientAddressTextEditingController =
      TextEditingController();
  final TextEditingController patientMobileTextEditingController =
      TextEditingController();
  final TextEditingController patientInitialConditionTextEditingController =
      TextEditingController();
  final TextEditingController descriptionTextEditingController =
      TextEditingController();
  final TextEditingController _patientAgeTextEditingController =
      TextEditingController();

  final TextEditingController appointmentDatePickerController =
      TextEditingController();
  final TextEditingController birthDatePickerController =
      TextEditingController();
  final TextEditingController appointmentStartTimePickerController =
      TextEditingController();
  final TextEditingController appointmentEndTimePickerController =
      TextEditingController();

  String? selectedTime;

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

  String? consultingDoctor;
  String? consultingDepartment;
  List<String> doctorName = [];
  List<String> doctorDepartment = [];

  String? username;
  String? Role;
  String? userID;
  bool? isLoading = false;

  @override
  void initState() {
    print("EditPatientScreen${widget.docid}");
    userID = _auth.currentUser!.uid;
    _fetchUserData();
    _fetchDoctorData();
    super.initState();
  }

  void _fetchDoctorData() async {
    try {
      QuerySnapshot usersSnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('Role', isEqualTo: 'Doctor')
          .get();

      doctorName.clear();
      doctorDepartment.clear();

      usersSnapshot.docs.forEach((doc) {
        final data = doc.data() as Map<String, dynamic>;
        doctorName.add(data['userName']);
        doctorDepartment.add(data['department']);
      });

      setState(() {});
    } catch (error) {
      // Handle error if fetching data fails
      print('Error fetching user data: $error');
    }
  }

  void _fetchUserData() async {
    print("hello");
    try {
      FirebaseFirestore.instance
          .collection('Appointments')
          .doc(widget.docid)
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            patientNameTextEditingController.text = ds.data()?['PatientName'];
            print("1 PatientName ${ds.data()?['PatientName']}");

            patientCNICTextEditingController.text = ds.data()?['PatientCnic'];
            print("2 PatientCnic ${ds.data()?['PatientCnic']}");

            patientCategory = ds.data()?['PatientCategory'];
            print("3 PatientCategory ${ds.data()?['PatientCategory']}");
            print("PatientCategory $patientCategory");

            patientGender = ds.data()?['PatientGender'];
            print("4 PatientGender ${ds.data()?['PatientGender']}");
            print("patientGender $patientGender");

            _patientAgeTextEditingController.text = ds.data()?['PatientAge'];
            print("5 PatientAge ${ds.data()?['PatientAge']}");

            appointmentDatePickerController.text =
                ds.data()?['AppointmentDate'];
            print("6 AppointmentDate ${ds.data()?['AppointmentDate']}");

            appointmentStartTimePickerController.text =
                ds.data()?['StartAppointmentTime'];
            print(
                "7 StartAppointmentTime ${ds.data()?['StartAppointmentTime']}");

            appointmentEndTimePickerController.text =
                ds.data()?['EndAppointmentTime'];
            print("8 EndAppointmentTime ${ds.data()?['EndAppointmentTime']}");

            patientMarriedStatus = ds.data()?['PatientMaritalStatus'];
            print(
                "9 PatientMaritalStatus ${ds.data()?['PatientMaritalStatus']}");
            print("patientMarriedStatus $patientMarriedStatus");

            patientAddressTextEditingController.text =
                ds.data()?['PatientAddress'];
            print("10 PatientAddress ${ds.data()?['PatientAddress']}");

            birthDatePickerController.text = ds.data()?['PatientDOB'];
            print("11 PatientDOB ${ds.data()?['PatientDOB']}");

            patientMobileTextEditingController.text =
                ds.data()?['PatientMobileNo'];
            print("12 PatientMobileNo ${ds.data()?['PatientMobileNo']}");

            consultingDoctor = ds.data()?['Consultant'];
            print("13 Consultant ${ds.data()?['Consultant']}");
            print("patientMarriedStatus $consultingDoctor");

            consultingDepartment = ds.data()?['Dapartment'];
            print("14 Dapartment ${ds.data()?['Dapartment']}");
            print("consultingDepartment $consultingDepartment");

            patientBloodType = ds.data()?['PatientBloodGroup'];
            print("15 PatientBloodGroup ${ds.data()?['PatientBloodGroup']}");
            print("patientBloodType $patientBloodType");

            patientInitialConditionTextEditingController.text =
                ds.data()?['PatientInitialCondition'];
            print(
                "16 PatientInitialCondition ${ds.data()?['PatientInitialCondition']}");

            // descriptionTextEditingController.text = ds.data()?['AppointmentDescription'];
            // print("17 AppointmentDescription ${ds.data()?['AppointmentDescription']}");

            isLoading = false;

            print("PatientCategory12 $patientCategory");
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  Future<void> fromDisplayTimeDialog() async {
    final TimeOfDay? time =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time != null) {
      selectedTime = time.format(context);

      setState(() {
        appointmentStartTimePickerController.text = time.format(context);
      });
    }
  }

  Future<void> twoDisplayTimeDialog() async {
    final TimeOfDay? time =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time != null) {
      selectedTime = time.format(context);

      setState(() {
        appointmentEndTimePickerController.text = time.format(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print("PatientCategory123 $patientCategory");

    final themeData = Theme.of(context);

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Edit Appointment",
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
                    title: "Edit Appointment",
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
                                    controller:
                                        _patientAgeTextEditingController,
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
                          //Date of  appointment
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
                                      "Date of Appointment",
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
                                    name: 'dateOfAppointment',
                                    controller: appointmentDatePickerController,
                                    decoration: const InputDecoration(
                                      labelText: "Select Date",
                                      hintText: "Select Date",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    readOnly: true,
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
                          //time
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
                                      "Appointment Time",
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
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    "From",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.16,
                                      child: FormBuilderTextField(
                                        name: 'from',
                                        controller:
                                            appointmentStartTimePickerController,
                                        decoration: const InputDecoration(
                                          labelText: "From",
                                          hintText: "From",
                                          border: OutlineInputBorder(),
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.always,
                                        ),
                                        enableSuggestions: false,
                                        validator:
                                            FormBuilderValidators.required(),
                                        onSaved: (value) => (),
                                        onTap: () {
                                          fromDisplayTimeDialog();
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          right: kDefaultPadding * 0.2),
                                      child: IconButton(
                                        iconSize: 25,
                                        icon: const Icon(
                                          Icons.access_time_outlined,
                                        ),
                                        // the method which is called
                                        // when button is pressed
                                        onPressed: () {
                                          fromDisplayTimeDialog();
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 5),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    "To",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.16,
                                      child: FormBuilderTextField(
                                        name: 'to',
                                        controller:
                                            appointmentEndTimePickerController,
                                        decoration: const InputDecoration(
                                          labelText: "To",
                                          hintText: "To",
                                          border: OutlineInputBorder(),
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.always,
                                        ),
                                        enableSuggestions: false,
                                        validator:
                                            FormBuilderValidators.required(),
                                        onSaved: (value) => (),
                                        onTap: () {
                                          twoDisplayTimeDialog();
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          right: kDefaultPadding * 0.2),
                                      child: IconButton(
                                        iconSize: 25,
                                        icon: const Icon(
                                          Icons.access_time_outlined,
                                        ),
                                        // the method which is called
                                        // when button is pressed
                                        onPressed: () {
                                          twoDisplayTimeDialog();
                                        },
                                      ),
                                    ),
                                  ],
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
                                    controller: birthDatePickerController,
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
                                      dateofBirthPicket();
                                    },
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
                          // Consulting Doctor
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
                                      "Consulting Doctor",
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
                                    width: MediaQuery.of(context).size.width *
                                        0.45,
                                    child: consultingDoctor != null
                                        ? FormBuilderDropdown(
                                            name: 'consultantDoctor',
                                            decoration: const InputDecoration(
                                              labelText: 'Select Doctor',
                                              border: OutlineInputBorder(),
                                              hoverColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                            ),
                                            allowClear: true,
                                            initialValue: consultingDoctor,
                                            focusColor: Colors.transparent,
                                            onChanged: (val) {
                                              setState(() {
                                                consultingDoctor =
                                                    val.toString();
                                              });
                                            },
                                            validator: FormBuilderValidators
                                                .required(),
                                            items: doctorName
                                                .map((e) => DropdownMenuItem(
                                                    value: e, child: Text(e)))
                                                .toList(),
                                          )
                                        : Text("hello")),
                              ],
                            ),
                          ),
                          //department Specilization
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
                                      "Doctor Department",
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
                                    width: MediaQuery.of(context).size.width *
                                        0.45,
                                    child: consultingDepartment != null
                                        ? FormBuilderDropdown(
                                            name: 'doctorDepartment',
                                            decoration: const InputDecoration(
                                              labelText: 'Select Department',
                                              border: OutlineInputBorder(),
                                              hoverColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                            ),
                                            allowClear: true,
                                            initialValue: consultingDepartment,
                                            focusColor: Colors.transparent,
                                            onChanged: (val) {
                                              setState(() {
                                                consultingDepartment =
                                                    val.toString();
                                              });
                                            },
                                            validator: FormBuilderValidators
                                                .required(),
                                            items: doctorDepartment
                                                .map((e) => DropdownMenuItem(
                                                    value: e, child: Text(e)))
                                                .toList(),
                                          )
                                        : Text("helloooooo")),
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
                          //Note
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
                                      "Note",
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
                                        descriptionTextEditingController,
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
        context: context,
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
        appointmentDatePickerController.text =
            formattedDate; //set output date to TextField value.
      });
    } else {}
  }

  void dateofBirthPicket() async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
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
        birthDatePickerController.text =
            formattedDate; //set output date to TextField value.
      });
    } else {}
  }

  Future postDetailsToFirestore() async {
    // calling our firestore
    // calling our user model
    // sedning these values
    if (_formKey.currentState!.validate()) {
      try {
        User? user = await _auth.currentUser;

        BookAppointmentModel appointmentModel = BookAppointmentModel();

        // writing all the values

        appointmentModel.PatientName =
            patientNameTextEditingController.text.trim();
        appointmentModel.uid = user!.uid;
        appointmentModel.PatientCnic =
            patientCNICTextEditingController.text.trim();
        appointmentModel.PatientCategory = patientCategory;
        appointmentModel.PatientGender = patientGender;
        appointmentModel.PatientBloodGroup = patientBloodType;
        appointmentModel.PatientAge =
            _patientAgeTextEditingController.text.trim();
        appointmentModel.AppointmentDate =
            appointmentDatePickerController.text.trim();
        appointmentModel.StartAppointmentTime =
            appointmentStartTimePickerController.text.trim();
        appointmentModel.EndAppointmentTime =
            appointmentEndTimePickerController.text.trim();
        appointmentModel.PatientAddress =
            patientAddressTextEditingController.text.trim();
        appointmentModel.PatientDOB = birthDatePickerController.text.trim();
        appointmentModel.PatientMobileNo =
            patientMobileTextEditingController.text.trim();
        appointmentModel.Consultant = consultingDoctor;
        appointmentModel.PatientMaritalStatus = patientMarriedStatus;

        appointmentModel.Dapartment = consultingDepartment;
        appointmentModel.PatientInitialCondition =
            patientInitialConditionTextEditingController.text.trim();

        print('object${appointmentModel.toMap()}');

        await firebaseFirestore
            .collection("Appointments")
            .doc(widget.docid)
            .update(appointmentModel.toMap());

        GoRouter.of(context).go(RouteUri.allAppointments);
      } catch (e) {
        print(e);
      }
    }
  }
}
