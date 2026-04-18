import 'package:cloud_firestore/cloud_firestore.dart';

class AddPatientModel {
  String? uid;
  String? PatientName;
  String? PatientCnic;
  String? PatientCategory;
  String? PatientGender;
  String? PatientBloodGroup;
  String? PatientAge;
  String? PatientDOB;

  String? PatientMobileNo;
  String? PatientAddress;
  String? PatientMaritalStatus;
  String? PatientProfileImageUrl;

  String? PatientSugerInfacted;
  String? PatientInitialCondition;

  AddPatientModel(
      {this.PatientName,
      this.PatientCnic,
      this.PatientCategory,
      this.PatientGender,
      this.PatientAge,
      this.PatientBloodGroup,
      this.PatientDOB,
      this.PatientAddress,
      this.PatientMobileNo,
      this.PatientMaritalStatus,
      this.PatientProfileImageUrl,
      this.PatientSugerInfacted,
      this.PatientInitialCondition,
      this.uid});

  // receiving data from server
  factory AddPatientModel.fromMap(map) {
    return AddPatientModel(
      uid: map['uid'],
      PatientName: map['PatientName'],
      PatientCnic: map['PatientCnic'],
      PatientCategory: map['PatientCategory'],
      PatientDOB: map['PatientDOB'],
      PatientGender: map['PatientGender'],
      PatientAge: map['PatientAge'],
      PatientBloodGroup: map['PatientBloodGroup'],
      PatientMobileNo: map['PatientMobileNo'],
      PatientAddress: map['PatientAddress'],
      PatientMaritalStatus: map['PatientMaritalStatus'],
      PatientProfileImageUrl: map['PatientProfileImageUrl'],
      PatientSugerInfacted: map['PatientSugerInfacted'],
      PatientInitialCondition: map['PatientInitialCondition'],
    );
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'PatientName': PatientName,
      'PatientCnic': PatientCnic,
      'PatientCategory': PatientCategory,
      'PatientGender': PatientGender,
      'PatientAge': PatientAge,
      'PatientBloodGroup': PatientBloodGroup,
      'PatientDOB': PatientDOB,
      'PatientMobileNo': PatientMobileNo,
      'PatientAddress': PatientAddress,
      'PatientMaritalStatus': PatientMaritalStatus,
      'PatientProfileImageUrl': PatientProfileImageUrl,
      'PatientSugerInfacted': PatientSugerInfacted,
      'PatientInitialCondition': PatientInitialCondition,
    };
  }

  AddPatientModel.fromSnapshot(DocumentSnapshot snapshot)
      : PatientName = snapshot['PatientName'],
        PatientCnic = snapshot['PatientCnic'],
        PatientCategory = snapshot['PatientCategory'],
        PatientGender = snapshot['PatientGender'],
        PatientBloodGroup = snapshot['PatientBloodGroup'],
        PatientAge = snapshot['PatientAge'],
        PatientMobileNo = snapshot['PatientMobileNo'],
        PatientAddress = snapshot['PatientAddress'],
        PatientMaritalStatus = snapshot['PatientMaritalStatus'],
        PatientProfileImageUrl = snapshot['PatientProfileImageUrl'],
        PatientDOB = snapshot['PatientDOB'],
        PatientSugerInfacted = snapshot['PatientSugerInfacted'],
        PatientInitialCondition = snapshot['PatientInitialCondition'];
}
