import 'package:cloud_firestore/cloud_firestore.dart';

class PendingTestListModel {
  String PatientName,
      PatientMobile,
      TestName,
      ConsultantName,
      LabAttendentName,
      ReportStatus,
      ReportDate;

  PendingTestListModel(
    this.ReportDate,
    this.ConsultantName,
    this.PatientMobile,
    this.TestName,
    this.PatientName,
    this.LabAttendentName,
    this.ReportStatus,
  );

  Map<String, dynamic> toMap() {
    return {
      'PatientName': PatientName,
      'TestName': TestName,
      'ConsultantName': ConsultantName,
      'PatientMobile': PatientMobile,
      'ReportDate': ReportDate,
      'LabAttendentName': LabAttendentName,
      'ReportStatus': ReportStatus,
    };
  }

  PendingTestListModel.fromSnapshot(DocumentSnapshot snapshot)
      : TestName = snapshot['TestName'],
        PatientName = snapshot['PatientName'],
        ConsultantName = snapshot['ConsultantName'],
        PatientMobile = snapshot['PatientMobile'],
        LabAttendentName = snapshot['LabAttendentName'],
        ReportStatus = snapshot['ReportStatus'],
        ReportDate = snapshot['ReportDate'];
}
