import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../constants/dimens.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';
import '../../app_router.dart';
import '../../models/AddMedicineModel.dart';

class EditMedicineScreen extends StatefulWidget {
  final docid;

  const EditMedicineScreen({super.key, required this.docid});

  @override
  State<EditMedicineScreen> createState() => _EditMedicineScreenState();
}

class _EditMedicineScreenState extends State<EditMedicineScreen> {
  final _formKey = GlobalKey<FormBuilderState>();

  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final TextEditingController medicineNameTextEditingController =
      TextEditingController();
  final TextEditingController medicineMlMgQuantityTextEditingController =
      TextEditingController();
  final TextEditingController medicineFormulaTextEditingController =
      TextEditingController();
  final TextEditingController medicineCompanyNameTextEditingController =
      TextEditingController();
  final TextEditingController medicineStockTextEditingController =
      TextEditingController();
  final TextEditingController medicinePurchaseDateTextEditingController =
      TextEditingController();
  final TextEditingController medicinePriceTextEditingController =
      TextEditingController();
  final TextEditingController medicineExpiryDateTextEditingController =
      TextEditingController();
  final TextEditingController medicineDescriptionTextEditingController =
      TextEditingController();

  String? username;
  String? Role;
  String? userID;
  bool? isLoading = false;

  String? medicineType;
  List<String> MedicineType = [
    "Tablet",
    "Capsules",
    "syrup",
    "Injections",
  ];
  String? medicineDoseUnit;
  List<String> MedicineDoseUnit = [
    "Ml",
    "Mg",
  ];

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
          .collection('Medicine')
          .doc(widget.docid)
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            medicineNameTextEditingController.text = ds.data()?['MedicineName'];
            medicineType = ds.data()?['MedicineType'];
            medicineMlMgQuantityTextEditingController.text =
                ds.data()?['MedicineDoseQuantity'];
            medicineDoseUnit = ds.data()?['MedicineDoseUnit'];
            medicineFormulaTextEditingController.text =
                ds.data()?['MedicineFormula'];
            medicineCompanyNameTextEditingController.text =
                ds.data()?['ComapnyName'];
            medicineStockTextEditingController.text =
                ds.data()?['MedicineStock'];
            medicinePurchaseDateTextEditingController.text =
                ds.data()?['MedicinePurchaseDate'];
            medicinePriceTextEditingController.text =
                ds.data()?['MedicinePrice'];
            medicineExpiryDateTextEditingController.text =
                ds.data()?['MedicineExpiryDate'];
            medicineDescriptionTextEditingController.text =
                ds.data()?['MedicineDescription'];

            isLoading = false;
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

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Edit Medicine",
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
                    title: "Edit Medicine",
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
                          //Medicine name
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
                                    "Medicine Name",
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
                                  name: 'medicineName',
                                  controller: medicineNameTextEditingController,
                                  decoration: const InputDecoration(
                                    labelText: "Medicine Name",
                                    hintText: "Medicine Name",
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
                          //Medicine Types tablet etc...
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
                                      "Medicine Type",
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
                                  child: medicineType != null
                                      ? FormBuilderDropdown(
                                          name: 'medicineTypes',
                                          decoration: const InputDecoration(
                                            labelText: "Medicine Type",
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          focusColor: Colors.transparent,
                                          initialValue: medicineType,
                                          onChanged: (val) {
                                            setState(() {
                                              medicineType = val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: MedicineType.map((e) =>
                                              DropdownMenuItem(
                                                  value: e,
                                                  child: Text(e))).toList(),
                                        )
                                      : Text("Select Medicine Type"),
                                ),
                              ],
                            ),
                          ),
                          //Medicine Ml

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
                                      "Add Medicine Ml/Mg",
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
                                      MediaQuery.of(context).size.width * 0.22,
                                  child: FormBuilderTextField(
                                    name: 'medicineMlMg',
                                    controller:
                                        medicineMlMgQuantityTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Dose Quantity",
                                      hintText: "200 Ml/Mg",
                                      helperText:
                                          '* Add medicine Quantity *200 Mg or Ml',
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.22,
                                  child: medicineType != null
                                      ? FormBuilderDropdown(
                                          name: 'medicineDoase',
                                          decoration: const InputDecoration(
                                            labelText: "Medicine Dose",
                                            border: OutlineInputBorder(),
                                            hoverColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                          ),
                                          allowClear: true,
                                          focusColor: Colors.transparent,
                                          initialValue: medicineDoseUnit,
                                          onChanged: (val) {
                                            setState(() {
                                              medicineDoseUnit = val.toString();
                                            });
                                          },
                                          validator:
                                              FormBuilderValidators.required(),
                                          items: MedicineDoseUnit.map((e) =>
                                              DropdownMenuItem(
                                                  value: e,
                                                  child: Text(e))).toList(),
                                        )
                                      : Text("Select Medicine Type"),
                                ),
                              ],
                            ),
                          ),
                          //Medicine Formula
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
                                      "Formula",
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
                                    name: 'medicineFormula',
                                    controller:
                                        medicineFormulaTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Formula",
                                      hintText: "Formula",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onSaved: (value) => (),
                                    onTap: () {},
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //Company Name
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
                                      "Company Name",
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
                                    name: 'companyName',
                                    controller:
                                        medicineCompanyNameTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Company",
                                      hintText: "Company",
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
                          //Mdicine Quantity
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
                                      "Stock",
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
                                    name: 'medicineStock',
                                    controller:
                                        medicineStockTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Stock",
                                      hintText: "Stock",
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
//Purchase Date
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
                                      "Purchase Date",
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
                                    name: 'purchaseDate',
                                    controller:
                                        medicinePurchaseDateTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Purchase Date",
                                      hintText: "Purchase Date",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onTap: () {
                                      manufactureDatePicket();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
//Price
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
                                      "Price",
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
                                    name: 'medicinePrice',
                                    controller:
                                        medicinePriceTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Price",
                                      hintText: "Price",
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
//Expiry Date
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
                                      "Expiry Date",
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
                                    name: 'expiryDate',
                                    controller:
                                        medicineExpiryDateTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Expiry Date",
                                      hintText: "Expiry Date",
                                      border: OutlineInputBorder(),
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.always,
                                    ),
                                    enableSuggestions: false,
                                    validator: FormBuilderValidators.required(),
                                    onTap: () {
                                      expiryDatePicket();
                                    },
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
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width:
                                  MediaQuery.of(context).size.width * 0.13,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        top: kDefaultPadding),
                                    child: Text(
                                      "Description",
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
                                    name: 'medicineDescription',
                                    controller:
                                        medicineDescriptionTextEditingController,
                                    decoration: const InputDecoration(
                                      labelText: "Description",
                                      hintText: "Description",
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
                                  Text('update'),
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

  void manufactureDatePicket() async {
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
        medicinePurchaseDateTextEditingController.text = formattedDate; //
        //set output date to TextField value.
      });
    } else {}
  }

  void expiryDatePicket() async {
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
        medicineExpiryDateTextEditingController.text =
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

        AddMedicineModel medicineModel = AddMedicineModel();

        // writing all the values

        medicineModel.MedicineName =
            medicineNameTextEditingController.text.trim();
        medicineModel.uid = user!.uid;
        medicineModel.MedicineDoseQuantity =
            medicineMlMgQuantityTextEditingController.text.trim();
        medicineModel.MedicineFormula =
            medicineFormulaTextEditingController.text.trim();
        medicineModel.ComapnyName =
            medicineCompanyNameTextEditingController.text.trim();
        medicineModel.MedicineStock =
            medicineStockTextEditingController.text.trim();
        medicineModel.MedicinePurchaseDate =
            medicinePurchaseDateTextEditingController.text.trim();
        medicineModel.MedicinePrice =
            medicinePriceTextEditingController.text.trim();
        medicineModel.MedicineExpiryDate =
            medicineExpiryDateTextEditingController.text.trim();
        medicineModel.MedicineDescription =
            medicineExpiryDateTextEditingController.text.trim();

        await firebaseFirestore
            .collection("Medicine")
            .doc(widget.docid)
            .update(medicineModel.toMap());
        GoRouter.of(context).go(RouteUri.medicienListDashboard);

        // Get.toNamed('Dashboard');
      } catch (e) {
        print(e);
      }
    }
  }
}
