import 'package:cloud_firestore/cloud_firestore.dart';

class AddPrescriptionModel {
  String? uid;
  String? PatientName;
  String? PatientCnic;
  String? PatientDOB;
  String? PatientGender;
  String? PatientBloodGroup;
  String? PatientAge;
  String? PatientMobileNo;
  String? ConsultantName;
  String? PrescriptionDate;
  List? MedicineList;
  List? TestsList;
  String? DoctorNote;
  String? NextFollowupDate;


  AddPrescriptionModel(
      {this.PatientName,
      this.PatientCnic,
      this.PatientDOB,
      this.PatientGender,
      this.PatientAge,
      this.PatientBloodGroup,
      this.PatientMobileNo,
      this.ConsultantName,
      this.PrescriptionDate,
      this.MedicineList,
      this.TestsList,
      this.DoctorNote,
      this.NextFollowupDate,
      this.uid});

  // receiving data from server
  factory AddPrescriptionModel.fromMap(map) {
    return AddPrescriptionModel(
      uid: map['uid'],
      PatientName: map['PatientName'],
      PatientCnic: map['PatientCnic'],
      PatientDOB: map['PatientDOB'],
      PatientGender: map['PatientGender'],
      PatientAge: map['PatientAge'],
      PatientBloodGroup: map['PatientBloodGroup'],
      PatientMobileNo: map['PatientMobileNo'],
      ConsultantName: map['ConsultantName'],
      PrescriptionDate: map['PrescriptionDate'],
      MedicineList: map['MedicineList'],
      TestsList: map['TestsList'],
      DoctorNote: map['DoctorNote'],
      NextFollowupDate: map['NextFollowupDate'],
    );
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'PatientName': PatientName,
      'PatientCnic': PatientCnic,
      'PatientDOB': PatientDOB,
      'PatientGender': PatientGender,
      'PatientAge': PatientAge,
      'PatientBloodGroup': PatientBloodGroup,
      'PatientMobileNo': PatientMobileNo,
      'ConsultantName': ConsultantName,
      'PrescriptionDate': PrescriptionDate,
      'MedicineList': MedicineList,
      'TestsList': TestsList,
      'DoctorNote': DoctorNote,
      'NextFollowupDate': NextFollowupDate,
    };
  }

  AddPrescriptionModel.fromSnapshot(DocumentSnapshot snapshot)
      : PatientName = snapshot['PatientName'],
        PatientCnic = snapshot['PatientCnic'],
        PatientDOB = snapshot['PatientDOB'],
        PatientGender = snapshot['PatientGender'],
        PatientBloodGroup = snapshot['PatientBloodGroup'],
        PatientAge = snapshot['PatientAge'],
        PatientMobileNo = snapshot['PatientMobileNo'],
        ConsultantName = snapshot['ConsultantName'],
        PrescriptionDate = snapshot['PrescriptionDate'],
        MedicineList = snapshot['MedicineList'],
        TestsList = snapshot['TestsList'],
        DoctorNote = snapshot['DoctorNote'],
        NextFollowupDate = snapshot['NextFollowupDate'];
}
