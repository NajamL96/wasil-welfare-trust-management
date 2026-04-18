// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class PatientListModel{
//   String PatientName,
//       PatientGender,
//       PatientAddress,
//       PatientMobile,
//       PatientDoB,
//       PatientAge,
//   PatientBloodGroup,
//   PatientStatus;
//
//   PatientListModel(
//       this.PatientDoB,
//       this.PatientAddress,
//       this.PatientMobile,
//       this.PatientGender,
//       this.PatientName,
//       this.PatientAge,
//       this.PatientBloodGroup,
//       this.PatientStatus
//       );
//
//   Map<String, dynamic> toMap() {
//     return {
//       'PatientName': PatientName,
//       'PatientGender': PatientGender,
//       'PatientAddress': PatientAddress,
//       'PatientMobile': PatientMobile,
//       'PatientDoB': PatientDoB,
//       'PatientAge':PatientAge,
//       'PatientBloodGroup':PatientBloodGroup,
//       'PatientStatus':PatientStatus,
//
//     };
//   }
//
//   PatientListModel.fromSnapshot(DocumentSnapshot snapshot)
//       : PatientGender = snapshot['PatientGender'],
//         PatientName = snapshot['PatientName'],
//         PatientAddress = snapshot['PatientAddress'],
//         PatientMobile = snapshot['PatientMobile'],
//         PatientAge = snapshot['PatientAge'],
//         PatientBloodGroup = snapshot['PatientBloodGroup'],
//         PatientStatus = snapshot['PatientStatus'],
//         PatientDoB = snapshot['PatientDoB'];
// }
//
