import 'package:cloud_firestore/cloud_firestore.dart';

class AddTestModel {
  String? TestName;
  String? uid;

  AddTestModel({
    this.TestName,
    this.uid,
  });

  // receiving data from server
  factory AddTestModel.fromMap(map) {
    return AddTestModel(
      uid: map['uid'],
      TestName: map['TestName'],
    );
  }

  // sending data to our server
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'TestName': TestName,
    };
  }

  AddTestModel.fromSnapshot(DocumentSnapshot snapshot)
      : TestName = snapshot['TestName'];
}
