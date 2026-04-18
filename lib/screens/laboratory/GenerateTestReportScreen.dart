import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../constants/dimens.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';
import '../../app_router.dart';
import '../../theme/theme_extensions/app_button_theme.dart';

class GenerateTestReportScreen extends StatefulWidget {
  const GenerateTestReportScreen({Key? key}) : super(key: key);

  @override
  State<GenerateTestReportScreen> createState() =>
      _GenerateTestReportScreenState();
}

class _GenerateTestReportScreenState extends State<GenerateTestReportScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  final _formKey4 = GlobalKey<FormBuilderState>();

  SingleValueDropDownController _selectCategory =
      SingleValueDropDownController();
  final TextEditingController _deservingPatientAMount = TextEditingController(text: "0");

  SingleValueDropDownController _selectStatus = SingleValueDropDownController();

  final TextEditingController _reportDatePicker =
  TextEditingController();

  String? selectCategory;
  String? selectStatus;
  String? selectBloodGroup;
  String? selectMaritalStatus;

  int deservingCost = 0;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "X Ray Report",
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //patient name
                          Padding(
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: const Text(
                                            " Jhon Smith",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(1.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.15,
                                          child: const Text(
                                            " 12340-1234567-9",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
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
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: const Text(
                                            " male",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(1.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.15,
                                          child: const Text(
                                            " 49 years",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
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
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: const Text(
                                            " Dr. Smith",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            "Test Name: ",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.15,
                                          child: const Text(
                                            "X Ray",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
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
                            padding:
                                const EdgeInsets.only(top: kDefaultPadding),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(1.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.1,
                                          child: const Text(
                                            "21/06/2023",
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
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
                                            style: TextStyle(fontSize: 18),
                                            softWrap: false,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.15,
                                          child: const Text(
                                            "0300-1234567",
                                            style: TextStyle(fontSize: 18),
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
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // medicine issued
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CardBody(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //Patient Category
                        Padding(
                          padding: const EdgeInsets.only(top: kDefaultPadding),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.13,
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
                                width: MediaQuery.of(context).size.width * 0.45,
                                child: DropDownTextField(
                                  readOnly: false,
                                  controller: _selectCategory,
                                  // clearOption: true,
                                  autovalidateMode: AutovalidateMode.always,
                                  clearIconProperty:
                                      IconProperty(color: Colors.black),
                                  dropDownItemCount: 4,
                                  dropDownList: const [
                                    DropDownValueModel(
                                        name: 'Deserving', value: "Deserving"),
                                    DropDownValueModel(
                                        name: 'Half Payment',
                                        value: "Half Payment"),
                                    DropDownValueModel(
                                        name: 'Self', value: "Self"),
                                  ],
                                  textFieldDecoration: const InputDecoration(
                                    labelText: "Category",
                                    hintText: "select Category",
                                    border: const OutlineInputBorder(),
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.always,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      selectCategory = (value
                                              as DropDownValueModel)
                                          .value; // Store the selected value in selectedRole
                                      // selectedRole = value.toString(); // Store the selected value in selectedRole
                                      print("selectCategory$selectCategory");
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(top: kDefaultPadding),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.13,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Text(
                                    "Test Cost",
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
                                child: selectCategory == "Deserving"
                                    ? FormBuilderTextField(
                                        name: 'testCost',
                                        controller: _deservingPatientAMount,
                                        readOnly: true,
                                        decoration: const InputDecoration(
                                          labelText: "Cost",
                                          hintText: "Cost",
                                          border: OutlineInputBorder(),
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.always,
                                        ),
                                        enableSuggestions: false,
                                        validator:
                                            FormBuilderValidators.required(),
                                        onSaved: (value) => (

                                        ),
                                      )
                                    : FormBuilderTextField(
                                        name: 'testCost',
                                        decoration: const InputDecoration(
                                          labelText: "Cost",
                                          hintText: "Cost",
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

                        //Status
                        Padding(
                          padding: const EdgeInsets.only(top: kDefaultPadding),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.13,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      top: kDefaultPadding),
                                  child: Text(
                                    "Test Status ",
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
                                child: DropDownTextField(
                                  readOnly: false,
                                  controller: _selectStatus,
                                  // clearOption: true,
                                  autovalidateMode: AutovalidateMode.always,
                                  clearIconProperty:
                                  IconProperty(color: Colors.black),
                                  dropDownItemCount: 4,
                                  dropDownList: const [
                                    DropDownValueModel(
                                        name: 'Pending', value: "Pending"),
                                    DropDownValueModel(
                                        name: 'Sample Collected', value: "Sample Collected"),
                                  ],
                                  textFieldDecoration: const InputDecoration(
                                    labelText: "Status",
                                    hintText: "select Status",
                                    border: const OutlineInputBorder(),
                                    floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      selectStatus = (value
                                      as DropDownValueModel)
                                          .value; // Store the selected value in selectedRole
                                      // selectedRole = value.toString(); // Store the selected value in selectedRole
                                      print("selectStatus$selectStatus");
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        //Report Date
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
                                    "Report Date",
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
                                  name: 'reportDatePicker',
                                  controller: _reportDatePicker,
                                  decoration: const InputDecoration(
                                    labelText: "Report Date",
                                    hintText: "Report Date",
                                    border: OutlineInputBorder(),
                                    floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                                  ),
                                  enableSuggestions: false,
                                  validator: FormBuilderValidators.required(),
                                  onSaved: (value) => (),
                                  onTap: () {
                                    reportDatePicket();
                                  },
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
                      onPressed: () {
                        GoRouter.of(context).go(RouteUri.pendingTestList);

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

  void reportDatePicket() async {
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
        _reportDatePicker.text =
            formattedDate; //set output date to TextField value.
      });
    } else {}
  }
}
