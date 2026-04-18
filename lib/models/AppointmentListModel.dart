// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class AppointmentListModel {
//   String PatientName,
//       PatientEmail,
//       AppointmentDate,
//       AppointmentStartTime,
//       AppointmentEndTime,
//       PatientMobile,
//       ConsultantDoctor,
//       PatientInitialCondition;
//
//   AppointmentListModel(
//       this.AppointmentEndTime,
//       this.AppointmentDate,
//       this.AppointmentStartTime,
//       this.PatientEmail,
//       this.PatientName,
//       this.PatientMobile,
//       this.ConsultantDoctor,
//       this.PatientInitialCondition);
//
//   Map<String, dynamic> toMap() {
//     return {
//       'PatientName': PatientName,
//       'PatientEmail': PatientEmail,
//       'AppointmentDate': AppointmentDate,
//       'AppointmentStartTime': AppointmentStartTime,
//       'AppointmentEndTime': AppointmentEndTime,
//       'PatientMobile': PatientMobile,
//       'ConsultantDoctor': ConsultantDoctor,
//       'PatientInitialCondition': PatientInitialCondition,
//     };
//   }
//
//   AppointmentListModel.fromSnapshot(DocumentSnapshot snapshot)
//       : PatientEmail = snapshot['PatientEmail'],
//         PatientName = snapshot['PatientName'],
//         AppointmentDate = snapshot['AppointmentDate'],
//         AppointmentStartTime = snapshot['AppointmentStartTime'],
//         PatientMobile = snapshot['PatientMobile'],
//         ConsultantDoctor = snapshot['ConsultantDoctor'],
//         PatientInitialCondition = snapshot['PatientInitialCondition'],
//         AppointmentEndTime = snapshot['AppointmentEndTime'];
// }
