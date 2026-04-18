import 'dart:math';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:wasil_trust_management_system/models/AddMedicineModel.dart';
import 'package:wasil_trust_management_system/screens/pharmacyDashboard/EditMedicineScreen.dart';

import '../../../app_router.dart';
import '../../../constants/dimens.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../theme/theme_extensions/app_data_table_theme.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';

List _resultsList = [];

class ViewAllMedicinsListScreen extends StatefulWidget {
  const ViewAllMedicinsListScreen({Key? key}) : super(key: key);

  @override
  State<ViewAllMedicinsListScreen> createState() =>
      _ViewAllMedicinsListScreenState();
}

class _ViewAllMedicinsListScreenState extends State<ViewAllMedicinsListScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _scrollController = ScrollController();

  final TextEditingController _searchController = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  late DataSource _dataSource;
  late Future resultsLoaded;
  List _allResults = [];
  String? uid;
  bool isloading = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    resultsLoaded = getUsersPastTripsStreamSnapshots();
  }

  _onSearchChanged() {
    searchResultsList();
  }

  searchResultsList() {
    var showResults = [];
    if (_searchController.text != "") {
      for (var tripSnapshot in _allResults) {
        var title = AddMedicineModel.fromSnapshot(tripSnapshot).MedicineName;
        if (title!.contains(_searchController.text)) {
          showResults.add(tripSnapshot);
        }
      }
    } else {
      showResults = List.from(_allResults);
    }
    setState(() {
      _resultsList = showResults;
      isloading = true;
    });
  }

  getUsersPastTripsStreamSnapshots() async {
    final User? user = await FirebaseAuth.instance.currentUser;
    final uid = user?.uid;
    var data = await FirebaseFirestore.instance.collection('Medicine').get();
    setState(() {
      _allResults = data.docs;

      print('dataDocs${data.docs}');
      print('dataDocs${_allResults}');
    });
    searchResultsList();
    return "complete";
  }

  @override
  Widget build(BuildContext context) {
    _dataSource = DataSource(_resultsList, context);
    var _rowsPerPage = PaginatedDataTable.defaultRowsPerPage;

    final themeData = Theme.of(context);
    final appDataTableTheme = Theme.of(context).extension<AppDataTableTheme>()!;

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Medicine List",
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
                    title: "Medicine List",
                    showDivider: true,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width ,
                      child: FormBuilder(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Row(

                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.12,
                                height: MediaQuery.of(context).size.height * 0.05,
                                child: ElevatedButton(
                                  onPressed: () {
                                    GoRouter.of(context).go(RouteUri.addMedicine);
                                  },
                                  style: themeData
                                      .extension<AppButtonTheme>()!
                                      .primaryElevated,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('Add New'),
                                      Padding(
                                        padding: const EdgeInsets.only(right: kDefaultPadding * 0.5),
                                        child: Icon(
                                          Icons.add,
                                          size: (themeData.textTheme.labelLarge!.fontSize! + 4.0),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.25,
                              child: FormBuilderTextField(
                                name: 'medicieName',
                                controller: _searchController,
                                decoration: InputDecoration(
                                    hintText: 'Search...',
                                    // Add a clear button to the search bar
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.clear),
                                      onPressed: () => _searchController.clear(),
                                    ),
                                    // Add a search icon or button to the search bar
                                    prefixIcon: IconButton(
                                      icon: Icon(Icons.search),
                                      onPressed: () {
                                        // Perform the search here
                                      },
                                    ),
                                    border: OutlineInputBorder()),
                                enableSuggestions: false,
                                validator: FormBuilderValidators.required(),
                                onSaved: (value) => (),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Data Table

                  isloading
                      ? SizedBox(
                          width: double.infinity,
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final double dataTableWidth =
                                  max(kScreenWidthMd, constraints.maxWidth);

                              return Scrollbar(
                                controller: _scrollController,
                                thumbVisibility: true,
                                trackVisibility: true,
                                scrollbarOrientation:
                                    ScrollbarOrientation.bottom,
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  controller: _scrollController,
                                  child: SizedBox(
                                    width: dataTableWidth,
                                    child: Theme(
                                        data: themeData.copyWith(
                                          cardTheme:
                                              appDataTableTheme.cardTheme,
                                          dataTableTheme: appDataTableTheme
                                              .dataTableThemeData,
                                        ),
                                        child: _resultsList.length != 0
                                            ? PaginatedDataTable(
                                                source: _dataSource,
                                                rowsPerPage:
                                                    _resultsList.length > 10
                                                        ? _rowsPerPage
                                                        : _resultsList.length,
                                                // horizontalMargin: 2.0,
                                                // columnSpacing: 2.0,
                                                showCheckboxColumn: false,
                                                showFirstLastButtons: true,
                                                columns: const [
                                                  DataColumn(
                                                      label: Text('Sr.'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text(
                                                          'Medicine Name')),
                                                  DataColumn(
                                                      label: Text(
                                                          'Medicine Dose')),
                                                  DataColumn(
                                                      label: Text('Dose Unit')),
                                                  DataColumn(
                                                      label:
                                                          Text('Company Name')),
                                                  DataColumn(
                                                      label: Text('Expiry'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text('Stock'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text('Action')),
                                                ],
                                              )
                                            : const Center(
                                                child: Text("No Data Found"))),
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      : const Center(child: Text("Loading...")),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DataSource extends DataTableSource {
  List medicineList = _resultsList;
  BuildContext context;

  DataSource(this.medicineList, this.context) {
    print("EMP LIST$medicineList");
  }

  @override
  DataRow getRow(int index) {
    var id = index + 1;

    return DataRow(cells: [
      DataCell(Text(id.toString())),
      DataCell(Text(medicineList[index]['MedicineName'].toString())),
      DataCell(Text(medicineList[index]['MedicineDoseQuantity'].toString())),
      DataCell(Text(medicineList[index]['MedicineDoseUnit'].toString())),
      DataCell(Text(medicineList[index]['ComapnyName'].toString())),
      DataCell(Text(medicineList[index]['MedicineExpiryDate'].toString())),
      DataCell(Text(medicineList[index]['MedicineStock'].toString())),
      DataCell(Builder(
        builder: (context) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: kDefaultPadding),
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditMedicineScreen(
                                  docid: medicineList[index].id.toString(),
                                )));
                    print("docid${medicineList[index].id.toString()}");
                  },
                  style: Theme.of(context)
                      .extension<AppButtonTheme>()!
                      .infoOutlined,
                  child: Text("Edit"),
                ),
              ),
              OutlinedButton(
                onPressed: () {
                  FirebaseFirestore.instance
                      .collection("Medicine")
                      .doc(medicineList[index].id)
                      .delete();
                  final dialog = AwesomeDialog(
                    context: context,
                    dialogType: DialogType.question,
                    title: "Confirm",
                    width: kDialogWidth,
                    btnOkText: "Yes",
                    btnOkOnPress: () {
                      final d = AwesomeDialog(
                        context: context,
                        dialogType: DialogType.SUCCES,
                        title: "Record Deleted Successfully",
                        width: kDialogWidth,
                        btnOkText: 'OK',
                        btnOkOnPress: () {
                          GoRouter.of(context).go(RouteUri.dashboard);
                        },
                      );

                      d.show();
                    },
                    btnCancelText: "Cancel",
                    btnCancelOnPress: () {
                      Navigator.of(context).pop();
                    },
                  );

                  dialog.show();
                },
                style: Theme.of(context)
                    .extension<AppButtonTheme>()!
                    .errorOutlined,
                child: Text("Delete"),
              ),
            ],
          );
        },
      )),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => medicineList.length;

  @override
  int get selectedRowCount => 0;
}
