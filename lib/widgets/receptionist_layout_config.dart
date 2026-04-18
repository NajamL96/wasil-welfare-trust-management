import 'package:flutter/material.dart';
import 'package:wasil_trust_management_system/widgets/portal_master_layout/sidebar.dart';

import '../app_router.dart';

final receptionestSidebarMenuConfigs = [
  SidebarMenuConfig(
    uri: RouteUri.dashboard,
    icon: Icons.dashboard_rounded,
    title: (context) => "Dashboard",
  ),
  SidebarMenuConfig(
    uri: RouteUri.allDoctor,
    icon: Icons.note_add_outlined,
    title: (context) => "View All Doctors",
  ),
  SidebarMenuConfig(
    uri: RouteUri.allPatients,
    icon: Icons.emoji_emotions,
    title: (context) => "View All Patients",
  ),
  SidebarMenuConfig(
    uri: RouteUri.addPatients,
    icon: Icons.emoji_emotions,
    title: (context) => "Add Patients",
  ),
  SidebarMenuConfig(
    uri: RouteUri.bookAppointment,
    icon: Icons.note_alt_rounded,
    title: (context) => "Book Appointment",
  ),
  SidebarMenuConfig(
    uri: RouteUri.allAppointments,
    icon: Icons.note_alt_rounded,
    title: (context) => "View All Appointments",
  ),
  SidebarMenuConfig(
    uri: RouteUri.medicalReports,
    icon: Icons.emoji_emotions,
    title: (context) => "Reports",
  ),
  SidebarMenuConfig(
    uri: '',
    icon: Icons.emoji_emotions_outlined,
    title: (context) => "Patients",
    children: [
      SidebarChildMenuConfig(
        uri: RouteUri.allPatients,
        icon: Icons.emoji_emotions,
        title: (context) => "View All Patients",
      ),
      SidebarChildMenuConfig(
        uri: RouteUri.addPatients,
        icon: Icons.emoji_emotions,
        title: (context) => "Add Patients",
      ),
      // SidebarChildMenuConfig(
      //   uri: RouteUri.editPatients,
      //   icon: Icons.emoji_emotions,
      //   title: (context) => "Edit Patients",
      // ),
      SidebarChildMenuConfig(
        uri: RouteUri.medicalReports,
        icon: Icons.emoji_emotions,
        title: (context) => "Reports",
      ),
    ],
  ),
  SidebarMenuConfig(
    uri: '',
    icon: Icons.calendar_today_sharp,
    title: (context) => "Appointment",
    children: [
      SidebarChildMenuConfig(
        uri: RouteUri.allAppointments,
        icon: Icons.note_alt_rounded,
        title: (context) => "View All Appointments",
      ),
      SidebarChildMenuConfig(
        uri: RouteUri.bookAppointment,
        icon: Icons.note_alt_rounded,
        title: (context) => "Book Appointment",
      ),
      // SidebarChildMenuConfig(
      //   uri: RouteUri.editAppointment,
      //   icon: Icons.note_alt_rounded,
      //   title: (context) => "Edit Appointment",
      // ),
    ],
  ),
];
// hello
