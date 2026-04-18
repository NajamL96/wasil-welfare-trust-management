import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:wasil_trust_management_system/models/AddPrescriptionModel.dart';

import '../../../constants/dimens.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';
import '../../app_router.dart';
import '../../theme/theme_extensions/app_button_theme.dart';

class AddPrescriptionScreen extends StatefulWidget {
  final docid;

  const AddPrescriptionScreen({super.key, required this.docid});

  @override
  State<AddPrescriptionScreen> createState() => _AddPrescriptionScreenState();
}

class _AddPrescriptionScreenState extends State<AddPrescriptionScreen> {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  String? uid;
  String? username;
  String? Role;

  final _formKey = GlobalKey<FormBuilderState>();
  final _formKey4 = GlobalKey<FormBuilderState>();

  final TextEditingController _nextVisitDatePickerController =
      TextEditingController();
  final TextEditingController
      medicineDosageQuantityInMgMlTextEditingController =
      TextEditingController();
  final TextEditingController medicineAdviceNoteTextEditingController =
      TextEditingController();
  final TextEditingController doctorNoteTextEditingController =
      TextEditingController();
  final TextEditingController labTestDescriptionTextEditingController =
      TextEditingController();

  List<Widget> labTestTextFields = [];

  List<Medicine> medicineList = [];
  List<LabTest> labTestList = [];

  String? medicineName;
  String? testName;
  String? medicineDosagePerDay;
  String? medicineDosageforDays;
  List<String> MedicineName = [];
  List<String> LabTestName = [];
  List<String> MedicinePerDay = [
    "1 Time a Day",
    "2 Times a Day",
    "3 Times a Day",
    "4 Times a Days",
  ];
  List<String> medicineforDays = [
    "For 3 Days",
    "For 5 Days",
    "For 1 Week",
    "For 2 Weeks",
    "For 3 Weeks",
    "For 1 Month",
    "For 2 Months",
    "For 3 Months",
  ];

  var PatientName;

  var PatientCnic;

  var PatientDOB;

  var PatientGender;
  var PatientAge;
  var PatientBloodGroup;
  var consultant;

  var AppointmentDate;
  var PatientMobileNo;

  @override
  void initState() {
    uid = _auth.currentUser!.uid;
    super.initState();
    _fetchUserData();
    fetchData();
  }

  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance.collection('users').doc(uid).get().then((ds) {
        if (ds.exists) {
          setState(() {
            username = ds.data()?['userName'];
            Role = ds.data()?['Role'];
            print("Role$Role");
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  void fetchData() async {
    try {
      QuerySnapshot usersSnapshot =
          await FirebaseFirestore.instance.collection('Medicine').get();

      MedicineName.clear();
      usersSnapshot.docs.forEach((doc) {
        final data = doc.data() as Map<String, dynamic>;
        MedicineName.add(data['MedicineName']);
      });

      setState(() {});
    } catch (error) {
      // Handle error if fetching data fails
      print('Error fetching user data: $error');
    }

    try {
      QuerySnapshot usersSnapshot =
          await FirebaseFirestore.instance.collection('TestsList').get();

      LabTestName.clear();
      usersSnapshot.docs.forEach((doc) {
        final data = doc.data() as Map<String, dynamic>;
        LabTestName.add(data['TestName']);
      });

      setState(() {});
    } catch (error) {
      // Handle error if fetching data fails
      print('Error fetching user data: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    print("docid${widget.docid}");
    print("MedicineName${MedicineName}");
    print("LabTestName${LabTestName}");

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Add Prescription",
              style: themeData.textTheme.headlineMedium,
            ),
          ),
          //patient info
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const CardHeader(
                    title: "Patient Basic Information",
                    showDivider: true,
                  ),
                  CardBody(
                    child: FormBuilder(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: StreamBuilder<DocumentSnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('Appointments')
                            .doc(widget.docid)
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return const Text('Something went wrong');
                          } else if (snapshot.hasData &&
                              snapshot.data != null) {
                            var documentData =
                                snapshot.data!.data() as Map<String, dynamic>;
                            PatientName = documentData['PatientName'];
                            PatientCnic = documentData['PatientCnic'];
                            PatientDOB = documentData['PatientDOB'];
                            PatientGender = documentData['PatientGender'];
                            PatientAge = documentData['PatientAge'];
                            PatientBloodGroup =
                                documentData['PatientBloodGroup'];
                            consultant = documentData['Consultant'];
                            AppointmentDate = documentData['AppointmentDate'];
                            PatientMobileNo = documentData['PatientMobileNo'];

                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Patient Name: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.1,
                                                child: Text(
                                                  PatientName,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Patient Cnic: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(1.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.15,
                                                child: Text(
                                                  PatientCnic,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.2,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Birth Data: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: Text(
                                                  PatientDOB,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Gender: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.1,
                                                child: Text(
                                                  PatientGender,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Age: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(1.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.15,
                                                child: Text(
                                                  PatientAge + "years",
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.2,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Blood Group: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: Text(
                                                  PatientBloodGroup,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Consultant: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.1,
                                                child: Text(
                                                  consultant,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Date: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(1.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.15,
                                                child: Text(
                                                  AppointmentDate,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.2,
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(4),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: const Text(
                                                  "Mobile: ",
                                                  style:
                                                      TextStyle(fontSize: 18),
                                                  softWrap: false,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.08,
                                                child: Text(
                                                  PatientMobileNo,
                                                  style: const TextStyle(
                                                      fontSize: 18),
                                                  softWrap: false,
                                                  textAlign: TextAlign.start,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return const Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.black,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          //medical history info
          const Padding(
            padding: EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CardHeader(
                    title: "Patient Medical History",
                    showDivider: true,
                  ),
                  CardBody(
                      child: Align(
                          alignment: Alignment.center,
                          child: Text(
                              "Patient medical history will be shown here"))),
                ],
              ),
            ),
          ),
          //add medicine info
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const CardHeader(
                    title: "add patient medicine",
                    showDivider: true,
                  ),
                  CardBody(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: kDefaultPadding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: medicineList.map((medicine) {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: Text(
                                            medicine.medicineName,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: Text(
                                            medicine.drugMg,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: Text(
                                            medicine.dosageTime,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: Text(
                                            medicine.drugDuration,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.3,
                                          child: Text(
                                            medicine.drugAdvice,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(bottom: kDefaultPadding),
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CardBody(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      //patient name
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.2,
                                              child: FormBuilderDropdown(
                                                name: 'medicineNAme',
                                                decoration:
                                                    const InputDecoration(
                                                  labelText: 'Select Medicine',
                                                  border: OutlineInputBorder(),
                                                  hoverColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                ),
                                                allowClear: true,
                                                // initialValue: ,
                                                focusColor: Colors.transparent,
                                                onChanged: (val) {
                                                  setState(() {
                                                    medicineName =
                                                        val.toString();
                                                  });
                                                },
                                                validator: FormBuilderValidators
                                                    .required(),
                                                items: MedicineName.map((e) =>
                                                        DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e)))
                                                    .toList(),
                                              )),
                                          const SizedBox(width: 10),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.15,
                                            child: FormBuilderTextField(
                                              name: 'drugMg',
                                              controller:
                                                  medicineDosageQuantityInMgMlTextEditingController,
                                              decoration: const InputDecoration(
                                                labelText: "Mg/Ml",
                                                hintText: "add Drug Ml/Mg",
                                                border: OutlineInputBorder(),
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                              ),
                                              enableSuggestions: false,
                                              validator: FormBuilderValidators
                                                  .required(),
                                              onSaved: (value) => (),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.15,
                                              child: FormBuilderDropdown(
                                                name: 'perDay',
                                                decoration:
                                                const InputDecoration(
                                                  labelText:
                                                      'select per day dosage',
                                                  border: OutlineInputBorder(),
                                                  hoverColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                ),
                                                allowClear: true,
                                                // initialValue: ,
                                                focusColor: Colors.transparent,
                                                onChanged: (val) {
                                                  setState(() {
                                                    medicineDosagePerDay =
                                                        val.toString();
                                                  });
                                                },
                                                validator: FormBuilderValidators
                                                    .required(),
                                                items: MedicinePerDay.map((e) =>
                                                        DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e)))
                                                    .toList(),
                                              )),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.2,
                                              child: FormBuilderDropdown(
                                                name: 'drugDuration',
                                                decoration:
                                                const InputDecoration(
                                                  labelText:
                                                      'select No of days to use medicine',
                                                  border: OutlineInputBorder(),
                                                  hoverColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                ),
                                                allowClear: true,
                                                // initialValue: ,
                                                focusColor: Colors.transparent,
                                                onChanged: (val) {
                                                  setState(() {
                                                    medicineDosageforDays =
                                                        val.toString();
                                                  });
                                                },
                                                validator: FormBuilderValidators
                                                    .required(),
                                                items: medicineforDays
                                                    .map((e) =>
                                                        DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e)))
                                                    .toList(),
                                              )
                                              // FormBuilderTextField(
                                              //   name: 'drugDuration',
                                              //   controller:
                                              //       medicineDaysDurationTextEditingController,
                                              //   decoration: const InputDecoration(
                                              //     labelText: "Duration",
                                              //     hintText:
                                              //         "Add No of days to use medicine",
                                              //     // helperText: "add medicine duration * no of days",
                                              //     border: OutlineInputBorder(),
                                              //     floatingLabelBehavior:
                                              //         FloatingLabelBehavior
                                              //             .always,
                                              //   ),
                                              //   enableSuggestions: false,
                                              //   validator: FormBuilderValidators
                                              //       .required(),
                                              //   onSaved: (value) => (),
                                              // ),
                                              ),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: kDefaultPadding),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.5,
                                              child: FormBuilderTextField(
                                                name: 'drugAdvice',
                                                controller:
                                                    medicineAdviceNoteTextEditingController,
                                                decoration:
                                                    const InputDecoration(
                                                  labelText: "Advice/Comment",
                                                  hintText: "Advice/Comment",
                                                  border: OutlineInputBorder(),
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .always,
                                                ),
                                                maxLines: 2,
                                                enableSuggestions: false,
                                                validator: FormBuilderValidators
                                                    .required(),
                                                onSaved: (value) => (),
                                              ),
                                            ),
                                            const SizedBox(width: 50),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.15,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.06,
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    // addMedicienmedicineTextFields();
                                                    saveMedicine();
                                                  },
                                                  style: themeData
                                                      .extension<
                                                          AppButtonTheme>()!
                                                      .successElevated,
                                                  child: const Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text('Add medicine'),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          //add lab test
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const CardHeader(
                    title: "LabTest",
                    showDivider: true,
                  ),
                  CardBody(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: kDefaultPadding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: labTestList.map((labTest) {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.2,
                                          child: Text(
                                            labTest.labTestName,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.4,
                                          child: Text(
                                            labTest.labTestDescription,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(bottom: kDefaultPadding),
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                CardBody(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.23,
                                              child: FormBuilderDropdown(
                                                name: 'labTest',
                                                decoration:
                                                    const InputDecoration(
                                                  labelText: 'Select Lab Test',
                                                  border: OutlineInputBorder(),
                                                  hoverColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                ),
                                                allowClear: true,
                                                // initialValue: ,
                                                focusColor: Colors.transparent,
                                                onChanged: (val) {
                                                  setState(() {
                                                    testName = val.toString();
                                                  });
                                                },
                                                validator: FormBuilderValidators
                                                    .required(),
                                                items: LabTestName.map((e) =>
                                                        DropdownMenuItem(
                                                            value: e,
                                                            child: Text(e)))
                                                    .toList(),
                                              )),
                                          const SizedBox(width: 20),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.3,
                                            child: FormBuilderTextField(
                                              name: 'testDescription',
                                              controller:
                                                  labTestDescriptionTextEditingController,
                                              decoration: const InputDecoration(
                                                labelText: "Description",
                                                hintText: "Test Description",
                                                border: OutlineInputBorder(),
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                              ),
                                              enableSuggestions: false,
                                              validator: FormBuilderValidators
                                                  .required(),
                                              onSaved: (value) => (),
                                            ),
                                          ),
                                          const SizedBox(width: 20),
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.15,
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.06,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                // addLabtestTextFields();
                                                saveLabTests();
                                              },
                                              style: themeData
                                                  .extension<AppButtonTheme>()!
                                                  .successElevated,
                                              child: const Row(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text('Add Lab Test'),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          //Doctor finding
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const CardHeader(
                    title: "Doctor Note",
                    showDivider: true,
                  ),
                  CardBody(
                    child: FormBuilder(
                      key: _formKey4,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //note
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
                                  // height:
                                  //     MediaQuery.of(context).size.height * 0.25,
                                  child: FormBuilderTextField(
                                    name: 'doctorNote',
                                    controller: doctorNoteTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Note",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    maxLines: 4,
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                              ],
                            ),
                          ),
//next follow up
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
                                      "Next Follow up date",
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
                                    name: 'selectNextDateVisit',
                                    controller: _nextVisitDatePickerController,
                                    decoration: const InputDecoration(
                                      labelText: "Next Follow up Data",
                                      hintText: "select",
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
                        ],
                      ),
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
                          Text('Submit'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 50),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.15,
                    height: MediaQuery.of(context).size.height * 0.05,
                    child: ElevatedButton(
                      onPressed: () {},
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
    );
  }


  void saveMedicine() {
    setState(() {
      // Collect data from text fields
      String medicinesName = medicineName.toString();
      String drugMg = medicineDosageQuantityInMgMlTextEditingController.text;
      String dosageTime = medicineDosagePerDay.toString();
      String drugDuration = medicineDosageforDays.toString();
      String drugAdvice = medicineAdviceNoteTextEditingController.text;

      // Create a Medicine object
      Medicine newMedicine = Medicine(
        medicineName: medicinesName,
        drugMg: drugMg,
        dosageTime: dosageTime,
        drugDuration: drugDuration,
        drugAdvice: drugAdvice,
      );
      // Add the Medicine object to the list
      medicineList.add(newMedicine);

      print("medicineList $medicineList");
      // Clear text fields
      medicineDosageQuantityInMgMlTextEditingController.clear();
      medicineAdviceNoteTextEditingController.clear();
    });
  }

  void saveLabTests() {
    setState(() {
      // Collect data from text fields
      String labTest = testName.toString();
      String LabTestDescription = labTestDescriptionTextEditingController.text;

      // Create a Medicine object
      LabTest newLabTest = LabTest(
        labTestName: labTest,
        labTestDescription: LabTestDescription,
      );
      // Add the Medicine object to the list
      labTestList.add(newLabTest);
      // Clear text fields
      labTestDescriptionTextEditingController.clear();
    });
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
        _nextVisitDatePickerController.text =
            formattedDate; //set output date to TextField value.
      });
    } else {}
  }

  Future postDetailsToFirestore() async {
    // calling our firestore
    // calling our user model
    // sedning these values
    // if (_formKey.currentState!.validate()) {
    try {
      User? user = await _auth.currentUser;

      AddPrescriptionModel medicineModel = AddPrescriptionModel();

      // writing all the values
      medicineModel.uid = user!.uid;
      print("uid ${medicineModel.uid}");

      medicineModel.PatientName = PatientName;
      print("PatientName ${medicineModel.PatientName}");

      medicineModel.PatientCnic = PatientCnic;
      print("PatientCnic ${medicineModel.PatientCnic}");

      medicineModel.PatientDOB = PatientDOB;
      print("PatientDOB ${medicineModel.PatientDOB}");

      medicineModel.PatientGender = PatientGender;
      print("PatientGender ${medicineModel.PatientGender}");

      medicineModel.PatientAge = PatientAge;
      print("PatientAge ${medicineModel.PatientAge}");

      medicineModel.PatientBloodGroup = PatientBloodGroup;
      print("PatientBloodGroup ${medicineModel.PatientBloodGroup}");

      medicineModel.ConsultantName = consultant;
      print("ConsultantName ${medicineModel.ConsultantName}");

      medicineModel.PrescriptionDate = AppointmentDate;
      print("PrescriptionDate ${medicineModel.PrescriptionDate}");

      medicineModel.PatientMobileNo = PatientMobileNo;
      print("PatientMobileNo ${medicineModel.PatientMobileNo}");

      medicineModel.MedicineList = medicineList;
      print("MedicineList ${medicineModel.MedicineList}");

      medicineModel.TestsList = labTestList;
      print("TestsList ${medicineModel.TestsList}");

      medicineModel.DoctorNote = doctorNoteTextEditingController.text.trim();
      print("DoctorNote ${medicineModel.DoctorNote}");

      medicineModel.NextFollowupDate =
          _nextVisitDatePickerController.text.trim();
      print("NextFollowupDate ${medicineModel.NextFollowupDate} ");

      await firebaseFirestore
          .collection("Prescription")
          .doc()
          .set(medicineModel.toMap());

      GoRouter.of(context).go(RouteUri.doctordashboard);
    } catch (e) {
      print(e);
    }
    // }
  }
}

class Medicine {
  final String medicineName;
  final String drugMg;
  final String dosageTime;
  final String drugDuration;
  final String drugAdvice;

  Medicine({
    required this.medicineName,
    required this.drugMg,
    required this.dosageTime,
    required this.drugDuration,
    required this.drugAdvice,
  });
}

class LabTest {
  final String labTestName;
  final String labTestDescription;

  LabTest({
    required this.labTestName,
    required this.labTestDescription,
  });
}