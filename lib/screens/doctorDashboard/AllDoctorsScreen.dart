import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:go_router/go_router.dart';

import '../../../app_router.dart';
import '../../../constants/dimens.dart';
import '../../../theme/theme_extensions/app_button_theme.dart';
import '../../../widgets/portal_master_layout/portal_master_layout.dart';

class AllDoctorScreen extends StatefulWidget {
  const AllDoctorScreen({Key? key}) : super(key: key);

  @override
  State<AllDoctorScreen> createState() => _AllDoctorScreenState();
}

class _AllDoctorScreenState extends State<AllDoctorScreen> {
  final _dataTableHorizontalScrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void dispose() {
    _dataTableHorizontalScrollController.dispose();

    super.dispose();
  }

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
   Doctors(
      name: 'Dr. John Smith',
      specialization: 'neurosurgeon',
      profilePicture: 'assets/images/app_logo.png',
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
              "Doctors List",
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
                      child: StreamBuilder<QuerySnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('users')
                            .where('Role', isEqualTo: 'Doctor')
                            .snapshots(),
                        builder: (context, snapshot) {
                          if (snapshot.hasError) {
                            return const Text('Something went wrong');
                          } else if (snapshot.hasData ||
                              snapshot.data != null) {
                            return GridView.builder(
                              itemCount: snapshot.data!.docs.length,
                              // itemCount: doctors.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 4,
                                      crossAxisSpacing: 2.0,
                                      mainAxisSpacing: 2.0),
                              itemBuilder: (BuildContext context, int index) {
                                QueryDocumentSnapshot<Object?>?
                                    documentSnapshot =
                                    snapshot.data?.docs[index];
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Card(
                                    clipBehavior: Clip.antiAlias,
                                    color: Colors.white,
                                    child: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(
                                              kDefaultPadding),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Padding(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.black,
                                                    radius: 40,
                                                    child: CircleAvatar(
                                                      radius: 38,
                                                      backgroundImage:
                                                          AssetImage(doctors[
                                                                  index]
                                                              .profilePicture),
                                                    ),
                                                  )),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Text(
                                                  documentSnapshot!['userName'],
                                                  style: textTheme.titleMedium!
                                                      .copyWith(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: Text(
                                                    documentSnapshot![
                                                        'department'],
                                                  )),
                                              Align(
                                                alignment: Alignment.center,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(10),
                                                  child: SizedBox(
                                                    height: 40.0,
                                                    width: 150.0,
                                                    child: OutlinedButton(
                                                      onPressed: () {
                                                        GoRouter.of(context).go(
                                                            RouteUri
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
                                );
                              },
                            );

                            //   ListView.builder(
                            //   shrinkWrap: true,
                            //   scrollDirection: Axis.horizontal,
                            //   itemCount: snapshot.data!.docs.length,
                            //   itemBuilder: (context, index) {
                            //     QueryDocumentSnapshot<Object?>?
                            //     documentSnapshot =
                            //     snapshot.data?.docs[index];
                            //     return
                            //
                            //       Padding(
                            //       padding: const EdgeInsets.all(8.0),
                            //       child: SizedBox(
                            //         height: 150.0,
                            //         width: summaryCardWidth,
                            //         child: Card(
                            //           clipBehavior: Clip.antiAlias,
                            //           color: Colors.white,
                            //           child: Stack(
                            //             children: [
                            //               Padding(
                            //                 padding:
                            //                 const EdgeInsets.all(
                            //                     kDefaultPadding),
                            //                 child: Column(
                            //                   crossAxisAlignment:
                            //                   CrossAxisAlignment
                            //                       .center,
                            //                   children: [
                            //                     Padding(
                            //                         padding:
                            //                         const EdgeInsets
                            //                             .all(10),
                            //                         child: CircleAvatar(
                            //                           backgroundColor:
                            //                           Colors.black,
                            //                           radius: 40,
                            //                           child:
                            //                           CircleAvatar(
                            //                             radius: 38,
                            //                             backgroundImage:
                            //                             AssetImage(doctors[
                            //                             index]
                            //                                 .profilePicture),
                            //                           ),
                            //                         )),
                            //                     Padding(
                            //                       padding:
                            //                       const EdgeInsets
                            //                           .all(5),
                            //                       child: Text(
                            //                         documentSnapshot!['userName'],
                            //                         style: textTheme
                            //                             .titleMedium!
                            //                             .copyWith(
                            //                           color:
                            //                           Colors.black,
                            //                           fontWeight:
                            //                           FontWeight
                            //                               .bold,
                            //                         ),
                            //                       ),
                            //                     ),
                            //                     Padding(
                            //                         padding:
                            //                         const EdgeInsets
                            //                             .all(10),
                            //                         child: Text(
                            //
                            //                           documentSnapshot!['department'],
                            //                         )
                            //                     ),
                            //                     Align(
                            //                       alignment:
                            //                       Alignment.center,
                            //                       child: Padding(
                            //                         padding:
                            //                         const EdgeInsets
                            //                             .all(10),
                            //                         child: SizedBox(
                            //                           height: 40.0,
                            //                           width: 150.0,
                            //                           child:
                            //                           OutlinedButton(
                            //                             onPressed: () {
                            //                               GoRouter.of(
                            //                                   context)
                            //                                   .go(RouteUri
                            //                                   .bookAppointment);
                            //                             },
                            //                             style: themeData
                            //                                 .extension<
                            //                                 AppButtonTheme>()!
                            //                                 .primaryOutlined,
                            //                             child: const Text(
                            //                                 'Book Appointment'),
                            //                           ),
                            //                         ),
                            //                       ),
                            //                     ),
                            //                   ],
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ),
                            //       ),
                            //     );
                            //
                            //   },
                            // );
                          }
                          return const Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.black,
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
