// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class MedicineListModel {
//   String MedicineName,
//       MedicineCategory,
//       MedicineMgMl,
//       MedicineCompanyName,
//       MedicineExpiryDate;
//   String MedicineStock;
//
//   MedicineListModel(
//       this.MedicineExpiryDate,
//       this.MedicineMgMl,
//       this.MedicineCompanyName,
//       this.MedicineCategory,
//       this.MedicineName,
//       this.MedicineStock,
// );
//
//   Map<String, dynamic> toMap() {
//     return {
//       'MedicineName': MedicineName,
//       'MedicineCategory': MedicineCategory,
//       'MedicineMgMl': MedicineMgMl,
//       'MedicineCompanyName': MedicineCompanyName,
//       'MedicineExpiryDate': MedicineExpiryDate,
//       'MedicineStock': MedicineStock,
//
//     };
//   }
//
//   MedicineListModel.fromSnapshot(DocumentSnapshot snapshot)
//       : MedicineCategory = snapshot['MedicineCategory'],
//         MedicineName = snapshot['MedicineName'],
//         MedicineMgMl = snapshot['MedicineMgMl'],
//         MedicineCompanyName = snapshot['MedicineCompanyName'],
//         MedicineStock = snapshot['MedicineStock'],
//         MedicineExpiryDate = snapshot['MedicineExpiryDate'];
// }
