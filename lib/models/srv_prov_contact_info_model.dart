import 'dart:convert';

class SrvProvContactInfoModel {
  final int? id;
  final String typeOfBusiness;
  final String companyType;
  final String companyName;
  final String contactName;
  final String streetAddress;
  String city;
  String state;
  final String zipCode;
  final String mobilePhoneNumber;
  final String officePhoneNumber;
  final String emailAddress;
  final String websiteUrl;
  final String image;
  final String rating;
  final String reviews;
  final String experience;
  final String languages;
  final String education;
  final String specialties;
  final String consultationFee;
  final String bio;
  final String videoConsultation;
  final String featured;
  String? distance;
  SrvProvContactInfoModel({
    this.id,
    required this.typeOfBusiness,
    required this.companyType,
    required this.companyName,
    required this.contactName,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.mobilePhoneNumber,
    required this.officePhoneNumber,
    required this.emailAddress,
    required this.websiteUrl,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.languages,
    required this.education,
    required this.specialties,
    required this.consultationFee,
    required this.bio,
    required this.videoConsultation,
    required this.featured,
    this.distance,
  });

  SrvProvContactInfoModel copyWith({
    int? id,
    String? typeOfBusiness,
    String? companyType,
    String? companyName,
    String? contactName,
    String? streetAddress,
    String? city,
    String? state,
    String? zipCode,
    String? mobilePhoneNumber,
    String? officePhoneNumber,
    String? emailAddress,
    String? websiteUrl,
    String? image,
    String? rating,
    String? reviews,
    String? experience,
    String? languages,
    String? education,
    String? specialties,
    String? consultationFee,
    String? bio,
    String? videoConsultation,
    String? featured,
    String? distance,
  }) {
    return SrvProvContactInfoModel(
      id: id ?? this.id,
      typeOfBusiness: typeOfBusiness ?? this.typeOfBusiness,
      companyType: companyType ?? this.companyType,
      companyName: companyName ?? this.companyName,
      contactName: contactName ?? this.contactName,
      streetAddress: streetAddress ?? this.streetAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      mobilePhoneNumber: mobilePhoneNumber ?? this.mobilePhoneNumber,
      officePhoneNumber: officePhoneNumber ?? this.officePhoneNumber,
      emailAddress: emailAddress ?? this.emailAddress,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      experience: experience ?? this.experience,
      languages: languages ?? this.languages,
      education: education ?? this.education,
      specialties: specialties ?? this.specialties,
      consultationFee: consultationFee ?? this.consultationFee,
      bio: bio ?? this.bio,
      videoConsultation: videoConsultation ?? this.videoConsultation,
      featured: featured ?? this.featured,
      distance: distance ?? this.distance,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (id != null) {
      result.addAll({'id': id});
    }
    result.addAll({'typeOfBusiness': typeOfBusiness});
    result.addAll({'companyType': companyType});
    result.addAll({'companyName': companyName});
    result.addAll({'contactName': contactName});
    result.addAll({'streetAddress': streetAddress});
    result.addAll({'city': city});
    result.addAll({'state': state});
    result.addAll({'zipCode': zipCode});
    result.addAll({'mobilePhoneNumber': mobilePhoneNumber});
    result.addAll({'officePhoneNumber': officePhoneNumber});
    result.addAll({'emailAddress': emailAddress});
    result.addAll({'websiteUrl': websiteUrl});
    result.addAll({'image': image});
    result.addAll({'rating': rating});
    result.addAll({'reviews': reviews});
    result.addAll({'experience': experience});
    result.addAll({'languages': languages});
    result.addAll({'education': education});
    result.addAll({'specialties': specialties});
    result.addAll({'consultationFee': consultationFee});
    result.addAll({'bio': bio});
    result.addAll({'videoConsultation': videoConsultation});
    result.addAll({'featured': featured});
    if (distance != null) {
      result.addAll({'distance': distance});
    }

    return result;
  }

  factory SrvProvContactInfoModel.fromMap(Map<String, dynamic> map) {
    return SrvProvContactInfoModel(
      id: (map['id'] as num?)?.toInt(),
      typeOfBusiness: map['typeOfBusiness'] ?? '',
      companyType: map['companyType'] ?? '',
      companyName: map['companyName'] ?? '',
      contactName: map['contactName'] ?? '',
      streetAddress: map['streetAddress'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      zipCode: map['zipCode'] ?? '',
      mobilePhoneNumber: map['mobilePhoneNumber'] ?? '',
      officePhoneNumber: map['officePhoneNumber'] ?? '',
      emailAddress: map['emailAddress'] ?? '',
      websiteUrl: map['websiteUrl'] ?? '',
      image: map['image'] ?? '',
      rating: map['rating'] ?? '',
      reviews: map['reviews'] ?? '',
      experience: map['experience'] ?? '',
      languages: map['languages'] ?? '',
      education: map['education'] ?? '',
      specialties: map['specialties'] ?? '',
      consultationFee: map['consultationFee'] ?? '',
      bio: map['bio'] ?? '',
      videoConsultation: map['videoConsultation'] ?? '',
      featured: map['featured'] ?? '',
      distance: map['distance'],
    );
  }

  String toJson() => json.encode(toMap());

  factory SrvProvContactInfoModel.fromJson(String source) =>
      SrvProvContactInfoModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'SrvProvContactInfoModel(id: $id, typeOfBusiness: $typeOfBusiness, companyType: $companyType, companyName: $companyName, contactName: $contactName, streetAddress: $streetAddress, city: $city, state: $state, zipCode: $zipCode, mobilePhoneNumber: $mobilePhoneNumber, officePhoneNumber: $officePhoneNumber, emailAddress: $emailAddress, websiteUrl: $websiteUrl, image: $image, rating: $rating, reviews: $reviews, experience: $experience, languages: $languages, education: $education, specialties: $specialties, consultationFee: $consultationFee, bio: $bio, videoConsultation: $videoConsultation, featured: $featured, distance: $distance)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SrvProvContactInfoModel &&
        other.id == id &&
        other.typeOfBusiness == typeOfBusiness &&
        other.companyType == companyType &&
        other.companyName == companyName &&
        other.contactName == contactName &&
        other.streetAddress == streetAddress &&
        other.city == city &&
        other.state == state &&
        other.zipCode == zipCode &&
        other.mobilePhoneNumber == mobilePhoneNumber &&
        other.officePhoneNumber == officePhoneNumber &&
        other.emailAddress == emailAddress &&
        other.websiteUrl == websiteUrl &&
        other.image == image &&
        other.rating == rating &&
        other.reviews == reviews &&
        other.experience == experience &&
        other.languages == languages &&
        other.education == education &&
        other.specialties == specialties &&
        other.consultationFee == consultationFee &&
        other.bio == bio &&
        other.videoConsultation == videoConsultation &&
        other.featured == featured &&
        other.distance == distance;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        typeOfBusiness.hashCode ^
        companyType.hashCode ^
        companyName.hashCode ^
        contactName.hashCode ^
        streetAddress.hashCode ^
        city.hashCode ^
        state.hashCode ^
        zipCode.hashCode ^
        mobilePhoneNumber.hashCode ^
        officePhoneNumber.hashCode ^
        emailAddress.hashCode ^
        websiteUrl.hashCode ^
        image.hashCode ^
        rating.hashCode ^
        reviews.hashCode ^
        experience.hashCode ^
        languages.hashCode ^
        education.hashCode ^
        specialties.hashCode ^
        consultationFee.hashCode ^
        bio.hashCode ^
        videoConsultation.hashCode ^
        featured.hashCode ^
        distance.hashCode;
  }
}
