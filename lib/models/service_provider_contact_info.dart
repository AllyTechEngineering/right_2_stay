// import 'package:flutter/foundation.dart';

class ServiceProviderContactInfo {
  final int? id;
  final String typeOfBusiness;
  final String companyName;
  final String websiteUrl;
  final String contactName;
  final String streetAddress;
  String city;
  String state;
  final String zipCode;
  final String mobilePhoneNumber;
  final String officePhoneNumber;
  final String emailAddress;
  String? distance;

  ServiceProviderContactInfo({
    this.id,
    required this.typeOfBusiness,
    required this.companyName,
    required this.websiteUrl,
    required this.contactName,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.mobilePhoneNumber,
    required this.officePhoneNumber,
    required this.emailAddress,
    this.distance,
  });

  ServiceProviderContactInfo copyWith({
    int? id,
    String? typeOfBusiness,
    String? companyName,
    String? websiteUrl,
    String? contactName,
    String? streetAddress,
    String? city,
    String? state,
    String? zipCode,
    String? mobilePhoneNumber,
    String? officePhoneNumber,
    String? emailAddress,
    String? distance,
  }) {
    return ServiceProviderContactInfo(
      id: id ?? this.id,
      typeOfBusiness: typeOfBusiness ?? this.typeOfBusiness,
      companyName: companyName ?? this.companyName,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      contactName: contactName ?? this.contactName,
      streetAddress: streetAddress ?? this.streetAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      mobilePhoneNumber: mobilePhoneNumber ?? this.mobilePhoneNumber,
      officePhoneNumber: officePhoneNumber ?? this.officePhoneNumber,
      emailAddress: emailAddress ?? this.emailAddress,
      distance: distance ?? this.distance,
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'typeOfBusiness': typeOfBusiness,
      'companyName': companyName,
      'websiteUrl': websiteUrl,
      'contactName': websiteUrl,
      'streetAddress': streetAddress,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'mobilePhoneNumber': mobilePhoneNumber,
      'officePhoneNumber': officePhoneNumber,
      'emailAddress': emailAddress,
      'distance': distance,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory ServiceProviderContactInfo.fromMap(Map<String, dynamic> map) {
    map.forEach((key, value) {
      //debugPrint('$key: $value');
    });
    return ServiceProviderContactInfo(
      id: map['id'] as int?,
      typeOfBusiness: map['typeOfBusiness'] as String? ?? '---',
      companyName: map['companyName'] as String? ?? '---',
      websiteUrl: map['websiteUrl'] as String? ?? '---',
      contactName: map['contactName'] as String? ?? '---',
      streetAddress: map['streetAddress'] as String? ?? '---',
      city: map['city'] as String? ?? '---',
      state: map['state'] as String? ?? '---',
      zipCode: map['zipCode'] as String? ?? '---',
      mobilePhoneNumber: map['mobilePhoneNumber'] as String? ?? '---',
      officePhoneNumber: map['officePhoneNumber'] as String? ?? '---',
      emailAddress: map['emailAddress'] as String? ?? '---',
      distance: map['distance'] as String? ?? '---',
    );
  }
}
