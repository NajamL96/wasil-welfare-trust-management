import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:wasil_trust_management_system/models/BookAppointmentModel.dart';
import 'package:wasil_trust_management_system/screens/doctorDashboard/AddPrescriptionScreen.dart';

import '../../constants/dimens.dart';
import '../../theme/theme_extensions/app_button_theme.dart';
import '../../theme/theme_extensions/app_data_table_theme.dart';
import '../../widgets/portal_master_layout/portal_master_layout.dart';

List _resultsList = [];

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({Key? key}) : super(key: key);

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final _scrollController = ScrollController();
  final _formKey = GlobalKey<FormBuilderState>();

  final TextEditingController _searchController = TextEditingController();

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
        var title = BookAppointmentModel.fromSnapshot(tripSnapshot).PatientName;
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
    var data =
        await FirebaseFirestore.instance.collection('Appointments').get();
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
    final size = MediaQuery.of(context).size;

    final summaryCardCrossAxisCount = (size.width >= kScreenWidthLg ? 4 : 2);

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Text(
            "Doctor Dashboard",
            style: themeData.textTheme.headlineMedium,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final summaryCardWidth = ((constraints.maxWidth -
                        (kDefaultPadding * (summaryCardCrossAxisCount - 1))) /
                    summaryCardCrossAxisCount);

                return Wrap(
                  direction: Axis.horizontal,
                  spacing: kDefaultPadding,
                  runSpacing: kDefaultPadding,
                  children: [
                    SummaryCard(
                      title: 'Today Patients',
                      value: '150',
                      icon: Icons.shopping_cart_rounded,
                      // backgroundColor: appColorScheme.info,
                      // textColor: themeData.colorScheme.onPrimary,
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      iconColor: Colors.black12,
                      width: summaryCardWidth,
                    ),
                    SummaryCard(
                      title: "Appointments",
                      value: '12',
                      icon: Icons.ssid_chart_rounded,
                      // backgroundColor: appColorScheme.success,
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      // textColor: themeData.colorScheme.onPrimary,
                      iconColor: Colors.black12,
                      width: summaryCardWidth,
                    ),
                    SummaryCard(
                      title: "Operations",
                      value: '44',
                      icon: Icons.group_add_rounded,
                      // backgroundColor: appColorScheme.warning,
                      // textColor: appColorScheme.buttonTextBlack,
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      iconColor: Colors.black12,
                      width: summaryCardWidth,
                    ),
                  ],
                );
              },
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
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: FormBuilder(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(kDefaultPadding),
                              child: Text(
                                "Upcoming Appointments",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .copyWith(
                                      color: Colors.black,
                                    ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.25,
                              child: FormBuilderTextField(
                                name: 'patientName',
                                controller: _searchController,
                                decoration: InputDecoration(
                                    hintText: 'Search...',
                                    // Add a clear button to the search bar
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.clear),
                                      onPressed: () =>
                                          _searchController.clear(),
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
                  const Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Visibility(
                      visible: true,
                      child: Divider(
                        height: 1.0,
                        thickness: 1.0,
                      ),
                    ),
                  ),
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
                                                      label: Text('Name')),
                                                  DataColumn(
                                                      label: Text(
                                                          'Appointment Date')),
                                                  DataColumn(
                                                      label: Text('Start Time'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text('End Time'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text('Mobile'),
                                                      numeric: true),
                                                  DataColumn(
                                                      label: Text(
                                                          'Consulting Doctor')),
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

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color backgroundColor;
  final Color textColor;
  final Color iconColor;
  final double width;

  const SummaryCard({
    Key? key,
    required this.title,
    required this.value,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.iconColor,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: 120.0,
      width: width,
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: backgroundColor,
        child: Stack(
          children: [
            Positioned(
              top: kDefaultPadding * 0.5,
              right: kDefaultPadding * 0.5,
              child: Icon(
                icon,
                size: 80.0,
                color: iconColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(kDefaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(bottom: kDefaultPadding * 0.5),
                    child: Text(
                      value,
                      style: textTheme.headlineMedium!.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    title,
                    style: textTheme.labelLarge!.copyWith(
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DataSource extends DataTableSource {
  List appointmentList = _resultsList;
  BuildContext context;

  DataSource(this.appointmentList, this.context) {
    print("EMP LIST$appointmentList");
  }

  @override
  DataRow getRow(int index) {
    var id = index + 1;

    return DataRow(cells: [
      DataCell(Text(id.toString())),
      DataCell(Text(appointmentList[index]['PatientName'].toString())),
      DataCell(Text(appointmentList[index]['AppointmentDate'].toString())),
      DataCell(Text(appointmentList[index]['StartAppointmentTime'].toString())),
      DataCell(Text(appointmentList[index]['EndAppointmentTime'].toString())),
      DataCell(Text(appointmentList[index]['PatientMobileNo'].toString())),
      DataCell(Text(appointmentList[index]['Consultant'].toString())),
      DataCell(Builder(
        builder: (context) {
          return SizedBox(
            height: 30.0,
            width: 150.0,
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddPrescriptionScreen(
                              docid: appointmentList[index].id.toString(),
                            )));

                // GoRouter.of(context).go(RouteUri.addPrescription);
              },
              style: Theme.of(context)
                  .extension<AppButtonTheme>()!
                  .primaryOutlined,
              child: const Text('Start Appointment'),
            ),
          );
        },
      )),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => appointmentList.length;

  @override
  int get selectedRowCount => 0;
}
