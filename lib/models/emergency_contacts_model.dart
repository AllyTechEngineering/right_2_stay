import 'package:uuid/uuid.dart';

class EmergencyContactsModel {
  final String uuid;
  final String firstName;
  final String lastName;
  final String mobilePhoneNumber;
  final String emailAddress;
  final String consulateCountry;
  final String emergencyMessage;
  final bool isConsulate;

  EmergencyContactsModel({
    required this.uuid, // UUID is now required
    required this.firstName,
    required this.lastName,
    required this.mobilePhoneNumber,
    required this.emailAddress,
    required this.consulateCountry,
    required this.emergencyMessage,
    required this.isConsulate,
  });

  // Generate a new contact with a UUID
  factory EmergencyContactsModel.newContact({
    required String firstName,
    required String lastName,
    required String mobilePhoneNumber,
    required String emailAddress,
    required String consulateCountry,
    required String emergencyMessage,
    required bool isConsulate,
  }) {
    return EmergencyContactsModel(
      uuid: const Uuid().v4(), // Generate a unique ID
      firstName: firstName,
      lastName: lastName,
      mobilePhoneNumber: mobilePhoneNumber,
      emailAddress: emailAddress,
      consulateCountry: consulateCountry,
      emergencyMessage: emergencyMessage,
      isConsulate: isConsulate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'firstName': firstName,
      'lastName': lastName,
      'mobilePhoneNumber': mobilePhoneNumber,
      'emailAddress': emailAddress,
      'consulateCountry': consulateCountry,
      'emergencyMessage': emergencyMessage,
      'isConsulate': isConsulate,
    };
  }

  static EmergencyContactsModel fromJson(Map<String, dynamic> json) {
    return EmergencyContactsModel(
      uuid: json['uuid'], // Use UUID
      firstName: json['firstName'],
      lastName: json['lastName'],
      mobilePhoneNumber: json['mobilePhoneNumber'],
      emailAddress: json['emailAddress'],
      consulateCountry: json['consulateCountry'],
      emergencyMessage: json['emergencyMessage'],
      isConsulate: json['isConsulate'],
    );
  }

  @override
  String toString() {
    return 'EmergencyContactsModel(uuid: $uuid, firstName: $firstName,lastName:,$lastName,mobilePhoneNumber: $mobilePhoneNumber, emailAddress: $emailAddress, consulateCountry: $consulateCountry, emergencyMessage: $emergencyMessage, isConsulate: $isConsulate)';
  }
}
