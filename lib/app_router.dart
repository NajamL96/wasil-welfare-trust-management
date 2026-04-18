import 'package:go_router/go_router.dart';
import 'package:wasil_trust_management_system/providers/user_data_provider.dart';
import 'package:wasil_trust_management_system/screens/authScreens/login_screen.dart';
import 'package:wasil_trust_management_system/screens/authScreens/logout_screen.dart';
import 'package:wasil_trust_management_system/screens/authScreens/my_profile_screen.dart';
import 'package:wasil_trust_management_system/screens/authScreens/register_screen.dart';
import 'package:wasil_trust_management_system/screens/dashboard_screen.dart';
import 'package:wasil_trust_management_system/screens/doctorDashboard/AddPrescriptionScreen.dart';
import 'package:wasil_trust_management_system/screens/doctorDashboard/AllDoctorsScreen.dart';
import 'package:wasil_trust_management_system/screens/doctorDashboard/doctor_dashboard_screen.dart';
import 'package:wasil_trust_management_system/screens/error_screen.dart';
import 'package:wasil_trust_management_system/screens/laboratory/AddTestScreen.dart';
import 'package:wasil_trust_management_system/screens/laboratory/BloodtestResult.dart';
import 'package:wasil_trust_management_system/screens/laboratory/GenerateTestReportScreen.dart';
import 'package:wasil_trust_management_system/screens/laboratory/ViewPendingTestListScreen.dart';
import 'package:wasil_trust_management_system/screens/laboratory/ViewTestListScreen.dart';
import 'package:wasil_trust_management_system/screens/laboratory/XRayResult.dart';
import 'package:wasil_trust_management_system/screens/pharmacyDashboard/AddMedicineScreen.dart';
import 'package:wasil_trust_management_system/screens/pharmacyDashboard/EditMedicineScreen.dart';
import 'package:wasil_trust_management_system/screens/pharmacyDashboard/IssueMedicineSreen.dart';
import 'package:wasil_trust_management_system/screens/pharmacyDashboard/ViewAllMedicinsListScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/appointment/AllAppointmentScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/appointment/BookAppointmentScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/appointment/EditAppointmentScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/patients/AddPatientScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/patients/AllPatientsScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/patients/EditPatientScreen.dart';
import 'package:wasil_trust_management_system/screens/receptiondashboard/patients/MedicalReportScreen.dart';
import 'package:wasil_trust_management_system/widgets/portal_master_layout/sidebar.dart';

class RouteUri {
  static const String home = '/';
  static const String dashboard = '/dashboard';
  static const String doctordashboard = '/doctordashboard';
  static const String allDoctor = '/allDoctor';
  static const String myProfile = '/my-profile';

  static const String allAppointments = '/allAppointments';
  static const String bookAppointment = '/bookAppointment';
  static const String editAppointment = '/editAppointment';
  static const String allPatients = '/allPatients';

  static const String addPatients = '/addPatients';
  static const String editPatients = '/editPatients';
  static const String medicalReports = '/medicalReports';
  static const String addPrescription = '/addPrescription';

  static const String addMedicine = '/addMedicine';
  static const String editMedicine = '/editMedicine';
  static const String issueMedicines = '/issueMedicines';
  static const String medicienListDashboard = '/medicienListDashboard';

  static const String viewAllTest = '/viewAllTest';
  static const String generateReport = '/generateReport';
  static const String bloodTestReport = '/bloodTestReport';
  static const String pendingTestList = '/pendingTestList';
  static const String xRayResult = '/xRayResult';
  static const String addTestName = '/addTestName';

  static const String logout = '/logout';

  // static const String form = '/form';
  // static const String generalUi = '/general-ui';
  // static const String colors = '/colors';
  // static const String text = '/text';
  // static const String buttons = '/buttons';
  // static const String dialogs = '/dialogs';
  static const String error404 = '/404';
  static const String login = '/login';
  static const String register = '/register';
  static const String crud = '/crud';
// static const String crudDetail = '/crud-detail';
// static const String iframe = '/iframe';
}

const List<String> unrestrictedRoutes = [
  RouteUri.error404,
  RouteUri.logout,
  // RouteUri.login, // Remove this line for actual authentication flow.
  // RouteUri.register, // Remove this line for actual authentication flow.
];

const List<String> publicRoutes = [
  RouteUri.login, // Enable this line for actual authentication flow.
  RouteUri.register, // Enable this line for actual authentication flow.
];

GoRouter appRouter(UserDataProvider userDataProvider) {
  print("Roleqweqweqweqweqwe$Role");
  return GoRouter(
    initialLocation: RouteUri.home,
    errorPageBuilder: (context, state) => NoTransitionPage<void>(
      key: state.pageKey,
      child: const ErrorScreen(),
    ),
    routes: [
      GoRoute(
        path: RouteUri.home,
        redirect: (context, state) => RouteUri.dashboard,
      ),
      GoRoute(
        path: RouteUri.dashboard,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const DashboardScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.doctordashboard,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const DoctorDashboardScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.addPrescription,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: AddPrescriptionScreen(
            docid: '',
          ),
        ),
      ),

      GoRoute(
        path: RouteUri.addMedicine,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AddMedicineScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.editMedicine,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: EditMedicineScreen(
            docid: '',
          ),
        ),
      ),
      GoRoute(
        path: RouteUri.issueMedicines,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const IssueMedicineSreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.medicienListDashboard,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const ViewAllMedicinsListScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.viewAllTest,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const ViewAllTestListScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.generateReport,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const GenerateTestReportScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.bloodTestReport,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const BloodtestResult(),
        ),
      ),

      GoRoute(
        path: RouteUri.xRayResult,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const XRayResult(),
        ),
      ),
      GoRoute(
        path: RouteUri.addTestName,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AddTestScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.pendingTestList,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const ViewPendingTestListScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.myProfile,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const MyProfileScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.allAppointments,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AllAppointmentScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.bookAppointment,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: BookAppointmentScreen(
            // patientDocId: '',
          ),
        ),
      ),
      GoRoute(
        path: RouteUri.editAppointment,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: EditAppointmentScreen(
            docid: '',
          ),
        ),
      ),

      GoRoute(
        path: RouteUri.allPatients,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AllPaitentScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.addPatients,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AddPatientScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.editPatients,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: EditPatientScreen(
            docid: '',
          ),
        ),
      ),
      GoRoute(
        path: RouteUri.medicalReports,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const MedicalReportScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.logout,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const LogoutScreen(),
        ),
      ),
      GoRoute(
        path: RouteUri.allDoctor,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const AllDoctorScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.login,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: const LoginScreen(),
        ),
      ),

      GoRoute(
        path: RouteUri.register,
        pageBuilder: (context, state) {
          return NoTransitionPage<void>(
            key: state.pageKey,
            child: const RegisterScreen(),
          );
        },
      ),


    ],
    redirect: (context, state) {
      if (unrestrictedRoutes.contains(state.matchedLocation)) {
        return null;
      } else if (publicRoutes.contains(state.matchedLocation)) {
        // Is public route.
        if (userDataProvider.isUserLoggedIn()) {
          // User is logged in, redirect to home page.
          return RouteUri.home;
        }
      } else {
        // Not public route.
        if (!userDataProvider.isUserLoggedIn()) {
          // User is not logged in, redirect to login page.
          return RouteUri.login;
        }
      }

      return null;
    },
  );
}
