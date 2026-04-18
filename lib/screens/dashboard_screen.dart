import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_router.dart';
import '../constants/dimens.dart';
import '../theme/theme_extensions/app_button_theme.dart';
import '../theme/theme_extensions/app_data_table_theme.dart';
import '../widgets/portal_master_layout/portal_master_layout.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Patient> patients = [
    Patient(
      name: 'John Doe',
      address: '123 Main Street',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Patient(
      name: 'Jane Smith',
      address: '456 Elm Street',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Patient(
      name: 'Jane Smith',
      address: '456 Elm Street',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Patient(
      name: 'Jane Smith',
      address: '456 Elm Street',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Patient(
      name: 'Jane Smith',
      address: '456 Elm Street',
      profilePicture: 'assets/images/app_logo.png',
    ),
    // Add more patients here
  ];

  final List<Doctors> doctors = [
    Doctors(
      name: 'Dr. John Smith',
      specialization: 'neurosurgeon',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Doctors(
      name: 'Dr. John Smith',
      specialization: 'neurosurgeon',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Doctors(
      name: 'Dr. John Smith',
      specialization: 'neurosurgeon',
      profilePicture: 'assets/images/app_logo.png',
    ),
    Doctors(
      name: 'Dr. John Smith',
      specialization: 'neurosurgeon',
      profilePicture: 'assets/images/app_logo.png',
    ),

    // Add more patients here
  ];


  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    DateTime startOfToday = DateTime(now.year, now.month, now.day);
    DateTime endOfToday = startOfToday.add(Duration(days: 1));
    final themeData = Theme.of(context);

    final appDataTableTheme = Theme.of(context).extension<AppDataTableTheme>()!;
    final size = MediaQuery.of(context).size;

    final summaryCardCrossAxisCount = (size.width >= kScreenWidthLg ? 4 : 2);

    return PortalMasterLayout(
      body: ListView(
        padding: const EdgeInsets.all(kDefaultPadding),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Dashboard",
                style: themeData.textTheme.headlineMedium,
              ),
              SizedBox(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(kDefaultPadding),
                      child: SizedBox(
                        height: 50.0,
                        width: 150.0,
                        child: ElevatedButton(
                          onPressed: () {
                            GoRouter.of(context).go(RouteUri.addPatients);
                          },
                          style: themeData
                              .extension<AppButtonTheme>()!
                              .primaryElevated,
                          child: const Text('Add Patient'),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(kDefaultPadding),
                      child: SizedBox(
                        height: 50.0,
                        width: 150.0,
                        child: ElevatedButton(
                          onPressed: () {
                            GoRouter.of(context).go(RouteUri.bookAppointment);
                          },
                          style: themeData
                              .extension<AppButtonTheme>()!
                              .primaryElevated,
                          child: Align(
                              alignment: Alignment.center,
                              child: const Text('Book Appointment')),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
                      title: 'Today Appointments',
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
                      title: "Week Appointments",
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
                      title: "Months Appointments",
                      value: '44',
                      icon: Icons.group_add_rounded,
                      // backgroundColor: appColorScheme.warning,
                      // textColor: appColorScheme.buttonTextBlack,
                      textColor: Colors.black,
                      backgroundColor: Colors.white,
                      iconColor: Colors.black12,
                      width: summaryCardWidth,
                    ),
                    SummaryCard(
                      title: "total Appointments",
                      value: '1000',
                      icon: Icons.report_gmailerrorred_rounded,
                      // backgroundColor: appColorScheme.error,
                      // textColor: themeData.colorScheme.onPrimary,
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.35,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(kDefaultPadding),
                            child: Text(
                              "Patients List",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          ),
                          const Visibility(
                            visible: true,
                            child: Divider(
                              height: 1.0,
                              thickness: 1.0,
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.45,
                            child: StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('Patients')
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (snapshot.hasError) {
                                  return const Text('Something went wrong');
                                } else if (snapshot.hasData ||
                                    snapshot.data != null) {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: snapshot.data!.docs.length,
                                    itemBuilder: (context, index) {
                                      QueryDocumentSnapshot<Object?>?
                                          documentSnapshot =
                                          snapshot.data?.docs[index];
                                      // String documentId = snapshot.data!.docs[index].id;
                                      //
                                      // print(
                                      //     "documentId${documentId}");
                                      return Card(
                                        key: ValueKey(
                                            snapshot.data!.docs[index].id),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                           const Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: SizedBox(
                                                height: 70,
                                                width: 70,
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.black,
                                                  radius: 30,
                                                  child: CircleAvatar(
                                                    radius: 28,
                                                    backgroundImage: AssetImage(
                                                        'assets/images/app_logo.png'), // backgroundImage: NetworkImage(documentSnapshot['PatientProfileImageUrl']), // Use NetworkImage to load image from URL
                                                    // backgroundImage: NetworkImage(documentSnapshot['PatientProfileImageUrl']), // Use NetworkImage to load image from URL
                                                  ),
                                                ),
                                                // CachedNetworkImage(
                                                //     imageUrl: documentSnapshot['PatientProfileImageUrl'],
                                                //
                                                //     imageBuilder: (context, imageProvider) =>
                                                //     CircleAvatar(
                                                //       backgroundColor: Colors.black,
                                                //       radius: 30,
                                                //       child: CircleAvatar(
                                                //         radius: 28,
                                                //         backgroundImage:imageProvider, // Use NetworkImage to load image from URL
                                                //       ),
                                                //     ),
                                                //     placeholder: (context, url) => const   CircleAvatar(
                                                //       backgroundColor: Colors.black,
                                                //       radius: 30,
                                                //       child: CircleAvatar(
                                                //         radius: 28,
                                                //         backgroundImage:AssetImage('assets/images/app_logo.png'),                                                      ),
                                                //     ),
                                                //     errorWidget: (context, url, error) =>
                                                //     const Icon(Icons.error)),
                                              ),
                                            ),
                                            Text(
                                              documentSnapshot!['PatientName'],
                                              textAlign: TextAlign.start,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                              ),
                                            ),
                                            Align(
                                              child: Text(
                                                documentSnapshot[
                                                    'PatientAddress'],
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: SizedBox(
                                                  height: 40.0,
                                                  width: 150.0,
                                                  child: OutlinedButton(
                                                    onPressed: () {
                                                      GoRouter.of(context).go(
                                                          RouteUri
                                                              .bookAppointment);
                                                      // Navigator.push(
                                                      //     context,
                                                      //     MaterialPageRoute(
                                                      //         builder: (context) => BookAppointmentScreen(
                                                      //           patientDocId: snapshot.data!.docs[index].id,
                                                      //         )));
                                                    },
                                                    style: themeData
                                                        .extension<
                                                            AppButtonTheme>()!
                                                        .primaryOutlined,
                                                    child: const Text(
                                                        'Book Appointment'),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                                return const Center(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.black,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: const EdgeInsets.all(kDefaultPadding),
                              child: SizedBox(
                                height: 40.0,
                                width: 120.0,
                                child: ElevatedButton(
                                  onPressed: () {
                                    GoRouter.of(context)
                                        .go(RouteUri.allPatients);
                                  },
                                  style: themeData
                                      .extension<AppButtonTheme>()!
                                      .infoElevated,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            right: kDefaultPadding * 0.5),
                                        child: Icon(
                                          Icons.visibility_rounded,
                                          size: (themeData.textTheme.labelLarge!
                                                  .fontSize! +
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
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.35,
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(kDefaultPadding),
                            child: Text(
                              "Today Appointments",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(
                                    color: Colors.black,
                                  ),
                            ),
                          ),
                          Visibility(
                            visible: true,
                            child: const Divider(
                              height: 1.0,
                              thickness: 1.0,
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.height * 0.45,

                            child: StreamBuilder<QuerySnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('Appointments')
                                  .snapshots(),
                              builder: (context, snapshot) {
                                if (snapshot.hasError) {
                                  return const Text('Something went wrong');
                                } else if (snapshot.hasData ||
                                    snapshot.data != null) {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: snapshot.data!.docs.length,
                                    itemBuilder: (context, index) {
                                      QueryDocumentSnapshot<Object?>?
                                          documentSnapshot =
                                          snapshot.data?.docs[index];
                                      return Card(
                                        key: ValueKey(
                                            snapshot.data!.docs[index].id),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const Padding(
                                              padding: EdgeInsets.all(8.0),
                                              child: SizedBox(
                                                height: 70,
                                                width: 70,
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.black,
                                                  radius: 30,
                                                  child: CircleAvatar(
                                                    radius: 28,
                                                    backgroundImage: AssetImage(
                                                        'assets/images/app_logo.png'), // backgroundImage: NetworkImage(documentSnapshot['PatientProfileImageUrl']), // Use NetworkImage to load image from URL
                                                  ),
                                                ),
                                                // CachedNetworkImage(
                                                //     imageUrl: documentSnapshot['PatientProfileImageUrl'],
                                                //
                                                //     imageBuilder: (context, imageProvider) =>
                                                //     CircleAvatar(
                                                //       backgroundColor: Colors.black,
                                                //       radius: 30,
                                                //       child: CircleAvatar(
                                                //         radius: 28,
                                                //         backgroundImage:imageProvider, // Use NetworkImage to load image from URL
                                                //       ),
                                                //     ),
                                                //     placeholder: (context, url) => const   CircleAvatar(
                                                //       backgroundColor: Colors.black,
                                                //       radius: 30,
                                                //       child: CircleAvatar(
                                                //         radius: 28,
                                                //         backgroundImage:AssetImage('assets/images/app_logo.png'),                                                      ),
                                                //     ),
                                                //     errorWidget: (context, url, error) =>
                                                //     const Icon(Icons.error)),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(5),
                                              child: Text(
                                                documentSnapshot![
                                                    'PatientName'],
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: Text(
                                                documentSnapshot![
                                                    'AppointmentDate'],
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: Text(
                                                documentSnapshot![
                                                    'StartAppointmentTime'],
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(10),
                                              child: Text(
                                                documentSnapshot!['Consultant'],
                                                textAlign: TextAlign.start,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                                return const Center(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.black,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: const EdgeInsets.all(kDefaultPadding),
                              child: SizedBox(
                                height: 40.0,
                                width: 120.0,
                                child: ElevatedButton(
                                  onPressed: () {
                                    GoRouter.of(context)
                                        .go(RouteUri.allAppointments);
                                  },
                                  style: themeData
                                      .extension<AppButtonTheme>()!
                                      .infoElevated,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            right: kDefaultPadding * 0.5),
                                        child: Icon(
                                          Icons.visibility_rounded,
                                          size: (themeData.textTheme.labelLarge!
                                                  .fontSize! +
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
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final summaryCardWidth = ((constraints.maxWidth -
                        (kDefaultPadding * (summaryCardCrossAxisCount - 1))) /
                    summaryCardCrossAxisCount);
                final textTheme = Theme.of(context).textTheme;

                return Wrap(
                  direction: Axis.horizontal,
                  spacing: kDefaultPadding,
                  runSpacing: kDefaultPadding,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.45,
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: kDefaultPadding),
                                      child: Text(
                                        "Doctors",
                                        style: themeData.textTheme.titleMedium,
                                      ),
                                    ),
                                    SizedBox(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: kDefaultPadding),
                                            child: SizedBox(
                                              height: 40.0,
                                              width: 120.0,
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  GoRouter.of(context)
                                                      .go(RouteUri.allDoctor);
                                                },
                                                style: themeData
                                                    .extension<
                                                        AppButtonTheme>()!
                                                    .infoElevated,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding: const EdgeInsets
                                                              .only(
                                                          right:
                                                              kDefaultPadding *
                                                                  0.5),
                                                      child: Icon(
                                                        Icons
                                                            .visibility_rounded,
                                                        size: (themeData
                                                                .textTheme
                                                                .labelLarge!
                                                                .fontSize! +
                                                            4.0),
                                                      ),
                                                    ),
                                                    const Text('View All'),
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
                              const Visibility(
                                visible: true,
                                child: Divider(
                                  height: 1.0,
                                  thickness: 1.0,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  height:
                                      MediaQuery.of(context).size.height * 0.35,
                                  child: StreamBuilder<QuerySnapshot>(
                                    stream: FirebaseFirestore.instance
                                        .collection('users')
                                        .where('Role', isEqualTo: 'Doctor')
                                        .snapshots(),
                                    builder: (context, snapshot) {
                                      if (snapshot.hasError) {
                                        return const Text(
                                            'Something went wrong');
                                      } else if (snapshot.hasData ||
                                          snapshot.data != null) {
                                        return ListView.builder(
                                          shrinkWrap: true,
                                          scrollDirection: Axis.horizontal,
                                          itemCount: snapshot.data!.docs.length,
                                          itemBuilder: (context, index) {
                                            QueryDocumentSnapshot<Object?>?
                                                documentSnapshot =
                                                snapshot.data?.docs[index];

                                            return Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: SizedBox(
                                                height: 150.0,
                                                width: summaryCardWidth,
                                                child: Card(
                                                  clipBehavior: Clip.antiAlias,
                                                  color: Colors.white,
                                                  child: Stack(
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets
                                                                .all(
                                                            kDefaultPadding),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                            .all(
                                                                        10),
                                                                child:
                                                                    CircleAvatar(
                                                                  backgroundColor:
                                                                      Colors
                                                                          .black,
                                                                  radius: 40,
                                                                  child:
                                                                      CircleAvatar(
                                                                    radius: 38,
                                                                    backgroundImage:
                                                                        AssetImage(
                                                                            doctors[index].profilePicture),
                                                                  ),
                                                                )),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(5),
                                                              child: Text(
                                                                documentSnapshot![
                                                                    'userName'],
                                                                style: textTheme
                                                                    .titleMedium!
                                                                    .copyWith(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                            Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(10),
                                                                child: Text(
                                                                  documentSnapshot![
                                                                      'department'],
                                                                )),
                                                            Align(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(10),
                                                                child: SizedBox(
                                                                  height: 40.0,
                                                                  width: 150.0,
                                                                  child:
                                                                      OutlinedButton(
                                                                    onPressed:
                                                                        () {
                                                                      GoRouter.of(
                                                                              context)
                                                                          .go(RouteUri
                                                                              .bookAppointment);
                                                                    },
                                                                    style: themeData
                                                                        .extension<
                                                                            AppButtonTheme>()!
                                                                        .primaryOutlined,
                                                                    child: const Text(
                                                                        'Book Appointment'),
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
                                              ),
                                            );
                                          },
                                        );
                                      }
                                      return const Center(
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            Colors.black,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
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

class Patient {
  final String name;
  final String address;
  final String profilePicture;

  Patient({
    required this.name,
    required this.address,
    required this.profilePicture,
  });
}

class Appointments {
  final String name;
  final String date;
  final String profilePicture;
  final String time;
  final String consultent;

  Appointments({
    required this.name,
    required this.date,
    required this.time,
    required this.consultent,
    required this.profilePicture,
  });
}

class Doctors {
  final String name;
  final String specialization;
  final String profilePicture;

  Doctors({
    required this.name,
    required this.specialization,
    required this.profilePicture,
  });
}
