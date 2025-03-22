import 'package:uuid/uuid.dart';

class EmergencyContactsModel {
  final String uuid;
  final String firstName;
  final String lastName;
  final String mobilePhoneNumber;
  final String emailAddress;
  final String country;
  final String emergencyMessage;
  final bool isConsulate;

  EmergencyContactsModel({
    required this.uuid, // UUID is now required
    required this.firstName,
    required this.lastName,
    required this.mobilePhoneNumber,
    required this.emailAddress,
    required this.country,
    required this.emergencyMessage,
    required this.isConsulate,
  });

  // Generate a new contact with a UUID
  factory EmergencyContactsModel.newContact({
    required String firstName,
    required String lastName,
    required String mobilePhoneNumber,
    required String emailAddress,
    required String? country,
    required String emergencyMessage,
    required bool isConsulate,
  }) {
    return EmergencyContactsModel(
      uuid: const Uuid().v4(), // Generate a unique ID
      firstName: firstName,
      lastName: lastName,
      mobilePhoneNumber: mobilePhoneNumber,
      emailAddress: emailAddress,
      country: country ?? 'Unknown', // Provide a default value if null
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
      'country': country,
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
      country: json['country'],
      emergencyMessage: json['emergencyMessage'],
      isConsulate: json['isConsulate'],
    );
  }

  @override
  String toString() {
    return 'EmergencyContactsModel(uuid: $uuid, firstName: $firstName,lastName:,$lastName,mobilePhoneNumber: $mobilePhoneNumber, emailAddress: $emailAddress, country: $country, emergencyMessage: $emergencyMessage, isConsulate: $isConsulate)';
  }
}
