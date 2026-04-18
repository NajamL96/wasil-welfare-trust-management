import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/dimens.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../theme/theme_extensions/app_color_scheme.dart';
import '../../../theme/theme_extensions/app_data_table_theme.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';
import '../../app_router.dart';

class ViewPendingTestListScreen extends StatefulWidget {
  const ViewPendingTestListScreen({Key? key}) : super(key: key);

  @override
  State<ViewPendingTestListScreen> createState() => _ViewPendingTestListScreenState();
}

class _ViewPendingTestListScreenState extends State<ViewPendingTestListScreen> {
  final _dataTableHorizontalScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void dispose() {
    _dataTableHorizontalScrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final appColorScheme = Theme.of(context).extension<AppColorScheme>()!;
    final appDataTableTheme = Theme.of(context).extension<AppDataTableTheme>()!;
    final size = MediaQuery.of(context).size;

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Padding(
            padding: const EdgeInsets.all(kDefaultPadding),
            child: Text(
              "Upcoming Tests",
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

                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.25,
                              child: FormBuilderTextField(
                                name: 'testName',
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
                  SizedBox(
                      width: double.infinity,
                      child: Scrollbar(
                        controller: _dataTableHorizontalScrollController,
                        thumbVisibility: true,
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          controller: _dataTableHorizontalScrollController,
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: Theme(
                              data: themeData.copyWith(
                                cardTheme: appDataTableTheme.cardTheme,
                                dataTableTheme:
                                    appDataTableTheme.dataTableThemeData,
                              ),
                              child: DataTable(
                                showCheckboxColumn: false,
                                showBottomBorder: true,
                                columns: const [
                                  DataColumn(label: Text('Sr.'), numeric: true),
                                  DataColumn(label: Text('''Patient\nName''')),
                                  DataColumn(label: Text('Mobile')),
                                  DataColumn(label: Text('Test Name')),
                                  DataColumn(label: Text('''Consultant\nName''')),
                                  DataColumn(label: Text('''Lab\nAttendant''')),
                                  DataColumn(label: Text('Status')),
                                  DataColumn(label: Text('Report Date'), numeric: true),
                                  DataColumn(label: Text('Report')),
                                  DataColumn(label: Text('Action')),
                                ],
                                rows: List.generate(8, (index) {
                                  return DataRow.byIndex(
                                    index: index,
                                    cells: [
                                      DataCell(Text('${index + 1}')),
                                      DataCell(Text('Lillian Miles')),
                                      DataCell(Text('03001234567')),
                                      DataCell(Text('Blood CP')),
                                      DataCell(Text('Tahsin Alam')),
                                      DataCell(Text('Philipp lackner')),
                                      DataCell(Text('Sample Collected')),
                                      const DataCell(Text('2022-06-30')),
                                      DataCell(
                                        Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Container(
                                                child: Image.asset(
                                                  'assets/images/app_logo.png',
                                                  height: 200,
                                                  width: 50,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(2.0),
                                              child: IconButton(
                                                icon: const Icon(Icons.download,
                                                    size: 20),
                                                onPressed: () {
                                                  // ...
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      DataCell(Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: IconButton(
                                                icon: const Icon(
                                                    Icons.edit_note_rounded,
                                                    size: 30),
                                                onPressed: () {
                                                  GoRouter.of(context).go(RouteUri.generateReport);
                                                }),
                                          ),
                                          SizedBox(
                                            height: 40.0,
                                            width: 120.0,
                                            child: ElevatedButton(
                                              onPressed: () {
                                                GoRouter.of(context).go(RouteUri.bloodTestReport);
                                              },
                                              style: themeData
                                                  .extension<AppButtonTheme>()!
                                                  .infoElevated,
                                              child: const Text('Add Result'),
                                            ),
                                          ),
                                        ],
                                      )),

                                      // DataCell(Text('${Random().nextInt(10000)}')),
                                    ],
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                      )),
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.all(kDefaultPadding),
                      child: SizedBox(
                        height: 40.0,
                        width: 120.0,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: themeData
                              .extension<AppButtonTheme>()!
                              .infoElevated,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    right: kDefaultPadding * 0.5),
                                child: Icon(
                                  Icons.visibility_rounded,
                                  size: (themeData
                                          .textTheme.labelLarge!.fontSize! +
                                      4.0),
                                ),
                              ),
                              const Text('View All'),
                            ],
                          ),
                        ),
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
}
