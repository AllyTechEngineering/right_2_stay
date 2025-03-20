class EmergencyContactsModel {
  String firstName = '-';
  String lastName = '-';
  String mobilePhoneNumber = '-';
  String emailAddress = '-';
  String emergencyMessage = '-';
  bool isConsulate = false;
  String counsulateCountry = '-';

  EmergencyContactsModel({
    required this.firstName,
    required this.lastName,
    required this.mobilePhoneNumber,
    required this.emailAddress,
    required this.emergencyMessage,
    this.isConsulate = false,
    this.counsulateCountry = '',
  });

  // Convert object to JSON Map
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'mobilePhoneNumber': mobilePhoneNumber,
      'emailAddress': emailAddress,
      'emergencyMessage': emergencyMessage,
      'isConsulate': isConsulate,
      'counsulateCountry': counsulateCountry,
    };
  }

  // Convert JSON Map back to object
  factory EmergencyContactsModel.fromJson(Map<String, dynamic> json) {
    return EmergencyContactsModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      mobilePhoneNumber: json['mobilePhoneNumber'],
      emailAddress: json['emailAddress'],
      emergencyMessage: json['emergencyMessage'],
      isConsulate: json['isConsulate'],
      counsulateCountry: json['counsulateCountry'],
    );
  }

  @override
  String toString() {
    return 'EmergencyContactsModel(firstName: $firstName, lastName: $lastName, mobilePhoneNumber: $mobilePhoneNumber, emailAddress: $emailAddress,isConsulate: $isConsulate, counsulateCountry: $counsulateCountry,emergencyMessage: $emergencyMessage)';
  }
}
