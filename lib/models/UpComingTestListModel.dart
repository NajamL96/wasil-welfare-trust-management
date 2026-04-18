import 'package:cloud_firestore/cloud_firestore.dart';

class UpComingTestListModel{
  String PatientName,
      PatientMobile,
      TestName,
      ConsultantName,

      AppointmentDate;

  UpComingTestListModel(
      this.AppointmentDate,
      this.ConsultantName,
      this.PatientMobile,
      this.TestName,
      this.PatientName,
  
      );

  Map<String, dynamic> toMap() {
    return {
      'PatientName': PatientName,
      'TestName': TestName,
      'ConsultantName': ConsultantName,
      'PatientMobile': PatientMobile,
      'AppointmentDate': AppointmentDate,


    };
  }

  UpComingTestListModel.fromSnapshot(DocumentSnapshot snapshot)
      : TestName = snapshot['TestName'],
        PatientName = snapshot['PatientName'],
        ConsultantName = snapshot['ConsultantName'],
        PatientMobile = snapshot['PatientMobile'],
        AppointmentDate = snapshot['AppointmentDate'];
}

