// import 'package:flutter/material.dart';
// import 'package:wasil_trust_management_system/widgets/portal_master_layout/portal_master_layout.dart';
// import 'package:wasil_trust_management_system/widgets/portal_master_layout/sidebar.dart';
//
// import '../app_router.dart';
//
// final sidebarMenuConfigs = [
//
//
//
//   SidebarMenuConfig(
//     uri: RouteUri.dashboard,
//     icon: Icons.dashboard_rounded,
//     title: (context) => "Dashboard",
//   ),
//
//   SidebarMenuConfig(
//     uri: '',
//     icon: Icons.dashboard_customize,
//     title: (context) => "Doctors",
//     children: [
//       SidebarChildMenuConfig(
//         uri: RouteUri.doctordashboard,
//         icon: Icons.dashboard_customize_outlined,
//         title: (context) => "Doctor Dashboard",
//       ),
//       // SidebarChildMenuConfig(
//       //   uri: RouteUri.addPrescription,
//       //   icon: Icons.note_add_outlined,
//       //   title: (context) => "Prescription",
//       // ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.allDoctor,
//         icon: Icons.note_add_outlined,
//         title: (context) => "View All Doctors",
//       ),
//     ],
//   ),
//
//   SidebarMenuConfig(
//     uri: '',
//     icon: Icons.emoji_emotions_outlined,
//     title: (context) => "Patients",
//     children: [
//       SidebarChildMenuConfig(
//         uri: RouteUri.allPatients,
//         icon: Icons.emoji_emotions,
//         title: (context) => "View All Patients",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.addPatients,
//         icon: Icons.emoji_emotions,
//         title: (context) => "Add Patients",
//       ),
//       // SidebarChildMenuConfig(
//       //   uri: RouteUri.editPatients,
//       //   icon: Icons.emoji_emotions,
//       //   title: (context) => "Edit Patients",
//       // ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.medicalReports,
//         icon: Icons.emoji_emotions,
//         title: (context) => "Reports",
//       ),
//     ],
//   ),
//
//   SidebarMenuConfig(
//     uri: '',
//     icon: Icons.calendar_today_sharp,
//     title: (context) => "Appointment",
//     children: [
//       SidebarChildMenuConfig(
//         uri: RouteUri.allAppointments,
//         icon: Icons.note_alt_rounded,
//         title: (context) => "View All Appointments",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.bookAppointment,
//         icon: Icons.note_alt_rounded,
//         title: (context) => "Book Appointment",
//       ),
//       // SidebarChildMenuConfig(
//       //   uri: RouteUri.editAppointment,
//       //   icon: Icons.note_alt_rounded,
//       //   title: (context) => "Edit Appointment",
//       // ),
//     ],
//   ),
//
//   SidebarMenuConfig(
//     uri: '',
//     icon: Icons.medication,
//     title: (context) => "Pharmacy",
//     children: [
//       SidebarChildMenuConfig(
//         uri: RouteUri.medicienListDashboard,
//         icon: Icons.note_alt_rounded,
//         title: (context) => "Medicine List",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.addMedicine,
//         icon: Icons.medication_outlined,
//         title: (context) => "Add Medicines",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.issueMedicines,
//         icon: Icons.medication_outlined,
//         title: (context) => "Issue Medicines",
//       ),
//       // SidebarChildMenuConfig(
//       //   uri: RouteUri.editMedicine,
//       //   icon: Icons.medication_outlined,
//       //   title: (context) => "Edit Medicines",
//       // ),
//     ],
//   ),
//
//   SidebarMenuConfig(
//     uri: '',
//     icon: Icons.interests_rounded,
//     title: (context) => "Lab Management",
//     children: [
//       SidebarChildMenuConfig(
//         uri: RouteUri.viewAllTest,
//         icon: Icons.circle_outlined,
//         title: (context) => "Upcoming Test List",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.pendingTestList,
//         icon: Icons.circle_outlined,
//         title: (context) => "Pending Test List",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.addTestName,
//         icon: Icons.circle_outlined,
//         title: (context) => "Add New Test",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.generateReport,
//         icon: Icons.circle_outlined,
//         title: (context) => "Start Test",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.bloodTestReport,
//         icon: Icons.circle_outlined,
//         title: (context) => "Blood test Report",
//       ),
//       SidebarChildMenuConfig(
//         uri: RouteUri.xRayResult,
//         icon: Icons.circle_outlined,
//         title: (context) => "X Ray Report",
//       ),
//
//     ],
//   ),
//
// ];
//
// // const localeMenuConfigs = [
// //   LocaleMenuConfig(
// //     languageCode: 'en',
// //     name: 'English',
// //   ),
// //   LocaleMenuConfig(
// //     languageCode: 'zh',
// //     scriptCode: 'Hans',
// //     name: '中文 (简体)',
// //   ),
// //   LocaleMenuConfig(
// //     languageCode: 'zh',
// //     scriptCode: 'Hant',
// //     name: '中文 (繁體)',
// //   ),
// // ];
