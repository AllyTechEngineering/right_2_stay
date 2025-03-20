class EmergencyContactsModel {
  final String firstName;
  final String lastName;
  final String mobilePhoneNumber;
  final String emailAddress;
  final String counsulateContactName;
  final String counsulatePhoneNumber;
  final String emergencyMessage;

  const EmergencyContactsModel({
    required this.firstName,
    required this.lastName,
    required this.mobilePhoneNumber,
    required this.emailAddress,
    required this.counsulateContactName,
    required this.counsulatePhoneNumber,
    required this.emergencyMessage,
  });

  // Convert object to JSON Map
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'mobilePhoneNumber': mobilePhoneNumber,
      'emailAddress': emailAddress,
      'counsulateContactName': counsulateContactName,
      'counsulatePhoneNumber': counsulatePhoneNumber,
      'emergencyMessage': emergencyMessage,
    };
  }

  // Convert JSON Map back to object
  factory EmergencyContactsModel.fromJson(Map<String, dynamic> json) {
    return EmergencyContactsModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      mobilePhoneNumber: json['mobilePhoneNumber'],
      emailAddress: json['emailAddress'],
      counsulateContactName: json['counsulateContactName'],
      counsulatePhoneNumber: json['counsulatePhoneNumber'],
      emergencyMessage: json['emergencyMessage'],
    );
  }
}