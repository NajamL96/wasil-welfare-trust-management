import 'package:cloud_firestore/cloud_firestore.dart';

class BookAppointmentModel {
  String? PatientName;
  String? PatientCnic;
  String? PatientCategory;
  String? uid;

  String? AppointmentDate;
  String? StartAppointmentTime;
  String? EndAppointmentTime;

  String? PatientMobileNo;
  String? PatientAddress;
  String? PatientDOB;
  String? PatientMaritalStatus;

  String? PatientGender;
  String? PatientBloodGroup;
  String? PatientAge;

  String? Consultant;
  String? Dapartment;
  String? PatientInitialCondition;

  BookAppointmentModel(
      {this.PatientName,
      this.PatientCnic,
      this.PatientCategory,
      this.AppointmentDate,
      this.StartAppointmentTime,
      this.EndAppointmentTime,
      this.PatientAddress,
      this.PatientGender,
      this.PatientAge,
      this.PatientBloodGroup,
      this.PatientMobileNo,
      this.PatientMaritalStatus,
      this.PatientDOB,
      this.Consultant,
      this.Dapartment,
      this.PatientInitialCondition,
      this.uid});

  // receiving data from server
  factory BookAppointmentModel.fromMap(map) {
    return BookAppointmentModel(
      uid: map['uid'],
      PatientName: map['PatientName'],
      PatientCnic: map['PatientCnic'],
      PatientCategory: map['PatientCategory'],
      AppointmentDate: map['AppointmentDate'],
      StartAppointmentTime: map['StartAppointmentTime'],
      EndAppointmentTime: map['EndAppointmentTime'],
      PatientMobileNo: map['PatientMobileNo'],
      PatientAddress: map['PatientAddress'],
      PatientDOB: map['PatientDOB'],
      Consultant: map['Consultant'],
      Dapartment: map['Dapartment'],
      PatientGender: map['PatientGender'],
      PatientAge: map['PatientAge'],
      PatientMaritalStatus: map['PatientMaritalStatus'],
      PatientBloodGroup: map['PatientBloodGroup'],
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
      'AppointmentDate': AppointmentDate,
      'StartAppointmentTime': StartAppointmentTime,
      'EndAppointmentTime': EndAppointmentTime,
      'PatientMobileNo': PatientMobileNo,
      'PatientAddress': PatientAddress,
      'PatientGender': PatientGender,
      'PatientAge': PatientAge,
      'PatientBloodGroup': PatientBloodGroup,
      'PatientDOB': PatientDOB,
      'Consultant': Consultant,
      'Dapartment': Dapartment,
      'PatientMaritalStatus': PatientMaritalStatus,
      'PatientInitialCondition': PatientInitialCondition,
    };
  }

  BookAppointmentModel.fromSnapshot(DocumentSnapshot snapshot)
      : PatientName = snapshot['PatientName'],
        PatientCnic = snapshot['PatientCnic'],
        PatientCategory = snapshot['PatientCategory'],
        AppointmentDate = snapshot['AppointmentDate'],
        StartAppointmentTime = snapshot['StartAppointmentTime'],
        EndAppointmentTime = snapshot['EndAppointmentTime'],
        PatientMobileNo = snapshot['PatientMobileNo'],
        PatientAddress = snapshot['PatientAddress'],
        PatientDOB = snapshot['PatientDOB'],
        PatientGender = snapshot['PatientGender'],
        PatientBloodGroup = snapshot['PatientBloodGroup'],
        PatientMaritalStatus = snapshot['PatientMaritalStatus'],
        PatientAge = snapshot['PatientAge'],
        Consultant = snapshot['Consultant'],
        Dapartment = snapshot['Dapartment'],
        PatientInitialCondition = snapshot['PatientInitialCondition'];
}
