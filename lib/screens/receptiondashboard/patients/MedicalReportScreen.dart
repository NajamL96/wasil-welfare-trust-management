import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../app_router.dart';
import '../../../constants/dimens.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../theme/theme_extensions/app_color_scheme.dart';
import '../../../theme/theme_extensions/app_data_table_theme.dart';
import '../../../utils/MySeparator.dart';
import '../../../widgets/card_elements.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';

class MedicalReportScreen extends StatefulWidget {
  const MedicalReportScreen({Key? key}) : super(key: key);

  @override
  State<MedicalReportScreen> createState() => _MedicalReportScreenState();
}

class _MedicalReportScreenState extends State<MedicalReportScreen> {
  final _dataTableHorizontalScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void dispose() {
    _dataTableHorizontalScrollController.dispose();

    super.dispose();
  }

  final List<Reports> reports = [
    Reports(
      consultantName: 'Dr. John Smith',
      patientName: 'Mr. Smith',
      testName: 'Lungs X-Ray',
      testDate:'20 JUL 2023',
    ),Reports(
      consultantName: 'Dr. John Smith',
      patientName: 'Mr. Smith',
      testName: 'Lungs X-Ray',
      testDate:'20 JUL 2023',
    ),Reports(
      consultantName: 'Dr. John Smith',
      patientName: 'Mr. Smith',
      testName: 'Lungs X-Ray',
      testDate:'20 JUL 2023',
    ),


    // Add more patients here
  ];

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    final size = MediaQuery.of(context).size;
    final summaryCardCrossAxisCount = (size.width >= kScreenWidthLg ? 4 : 2);
    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Patient Reports",
              style: themeData.textTheme.headlineMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: kDefaultPadding),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final textTheme = Theme.of(context).textTheme;
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height,
                  child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: GridView.builder(
                        itemCount: reports.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: (1 / .8),
                            crossAxisSpacing: 3.0,
                            mainAxisSpacing: 3.0),
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              color: Color.fromRGBO(	240, 248, 255,0.7),
                              child: Stack(
                                children: [
                                  Padding(
                                    padding:
                                    const EdgeInsets.all(kDefaultPadding),
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.25,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: SizedBox(
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child: Text(
                                                    "Consultant Name: ",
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
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child: Text(
                                                    reports[index].consultantName,
                                                    style:
                                                    textTheme.titleMedium!.copyWith(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: kDefaultPadding, bottom: kDefaultPadding),
                                          child: const MySeparator(color: Colors.grey),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.25,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: SizedBox(
                                                  width: MediaQuery.of(context).size.width* 0.1,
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
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child: Text(
                                                    reports[index].patientName,
                                                    style:
                                                    textTheme.titleMedium!.copyWith(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.25,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: SizedBox(
                                                  width: MediaQuery.of(context).size.width* 0.1,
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
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child: Text(
                                                    reports[index].patientName,
                                                    style:
                                                    textTheme.titleMedium!.copyWith(
                                                      color: Colors.black,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: MediaQuery.of(context).size.width * 0.25,
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: SizedBox(
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child: const Text(
                                                    "Test Date: ",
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
                                                  width: MediaQuery.of(context).size.width* 0.1,
                                                  child:  Text(
                                                      reports[index].testDate),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: kDefaultPadding, bottom: kDefaultPadding),
                                          child: const MySeparator(color: Colors.grey),
                                        ),
                                        Align(
                                          alignment: Alignment.center,
                                          child: Padding(
                                            padding: const EdgeInsets.all(10),
                                            child: SizedBox(
                                              height: 40.0,
                                              width: 150.0,
                                              child: OutlinedButton(
                                                onPressed: () {
                                                  var snackBar = const SnackBar(content: Text('Report Not Available'));
                                                  ScaffoldMessenger.of(context).showSnackBar(snackBar);
                                                },
                                                style: themeData
                                                    .extension<AppButtonTheme>()!
                                                    .primaryOutlined,
                                                child: const Text(
                                                    'View Result'),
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
                          );
                        },
                      )),
                );
              },

            ),
          ),
        ],
      ),
    );
  }
}

class Reports {
  final String consultantName;
  final String patientName;
  final String testName;
  final String testDate;

  Reports({
    required this.consultantName,
    required this.patientName,
    required this.testName,
    required this.testDate,
  });
}
