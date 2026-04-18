import 'package:cloud_firestore/cloud_firestore.dart';

class AddMedicineModel {
  String? MedicineName;
  String? MedicineDoseQuantity;
  String? MedicineType;
  String? MedicineDoseUnit;

  String? MedicineFormula;
  String? uid;

  String? ComapnyName;
  String? MedicineStock;
  String? MedicinePurchaseDate;

  String? MedicinePrice;
  String? MedicineExpiryDate;

  String? MedicineDescription;

  AddMedicineModel({
    this.MedicineName,
    this.MedicineDoseQuantity,
    this.MedicineFormula,
    this.ComapnyName,
    this.MedicineStock,
    this.MedicinePurchaseDate,
    this.MedicineExpiryDate,
    this.MedicinePrice,
    this.MedicineDescription,
    this.MedicineType,
    this.MedicineDoseUnit,
    this.uid,
  });

  // receiving data from server
  factory AddMedicineModel.fromMap(map) {
    return AddMedicineModel(
      uid: map['uid'],
      MedicineName: map['MedicineName'],
      MedicineType: map['MedicineType'],
      MedicineDoseQuantity: map['MedicineDoseQuantity'],
      MedicineDoseUnit: map['MedicineDoseUnit'],
      MedicineFormula: map['MedicineFormula'],
      ComapnyName: map['ComapnyName'],
      MedicineStock: map['MedicineStock'],
      MedicinePurchaseDate: map['MedicinePurchaseDate'],
      MedicinePrice: map['MedicinePrice'],
      MedicineExpiryDate: map['MedicineExpiryDate'],
      MedicineDescription: map['MedicineDescription'],
    );
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'MedicineName': MedicineName,
      'MedicineType': MedicineType,
      'MedicineDoseQuantity': MedicineDoseQuantity,
      'MedicineDoseUnit': MedicineDoseUnit,
      'MedicineFormula': MedicineFormula,
      'ComapnyName': ComapnyName,
      'MedicineStock': MedicineStock,
      'MedicinePurchaseDate': MedicinePurchaseDate,
      'MedicinePrice': MedicinePrice,
      'MedicineExpiryDate': MedicineExpiryDate,
      'MedicineDescription': MedicineDescription,
    };
  }

  AddMedicineModel.fromSnapshot(DocumentSnapshot snapshot)
      : MedicineName = snapshot['MedicineName'],
        MedicineType = snapshot['MedicineType'],
        MedicineDoseQuantity = snapshot['MedicineDoseQuantity'],
        MedicineDoseUnit = snapshot['MedicineDoseUnit'],
        MedicineFormula = snapshot['MedicineFormula'],
        ComapnyName = snapshot['ComapnyName'],
        MedicineStock = snapshot['MedicineStock'],
        MedicinePurchaseDate = snapshot['MedicinePurchaseDate'],
        MedicinePrice = snapshot['MedicinePrice'],
        MedicineExpiryDate = snapshot['MedicineExpiryDate'],
        MedicineDescription = snapshot['MedicineDescription'];
}
