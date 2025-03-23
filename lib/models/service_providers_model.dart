class ServiceProvidersModel {
  final String legal;
  final String food;
  final String consulate;
  final String benefits;
  final String travel;
  final String housing;
  final String jobs;
  final String immigration;
  final String healthcare;
  final String education;
  final String transportation;
  ServiceProvidersModel({
    required this.legal,
    required this.food,
    required this.consulate,
    required this.benefits,
    required this.travel,
    required this.housing,
    required this.jobs,
    required this.immigration,
    required this.healthcare,
    required this.education,
    required this.transportation,
  });

  ServiceProvidersModel copyWith({
    String? legal,
    String? food,
    String? consulate,
    String? benefits,
    String? travel,
    String? housing,
    String? jobs,
    String? immigration,
    String? healthcare,
    String? education,
    String? transportation,
  }) {
    return ServiceProvidersModel(
      legal: legal ?? this.legal,
      food: food ?? this.food,
      consulate: consulate ?? this.consulate,
      benefits: benefits ?? this.benefits,
      travel: travel ?? this.travel,
      housing: housing ?? this.housing,
      jobs: jobs ?? this.jobs,
      immigration: immigration ?? this.immigration,
      healthcare: healthcare ?? this.healthcare,
      education: education ?? this.education,
      transportation: transportation ?? this.transportation,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'legal': legal});
    result.addAll({'food': food});
    result.addAll({'consulate': consulate});
    result.addAll({'benefits': benefits});
    result.addAll({'travel': travel});
    result.addAll({'housing': housing});
    result.addAll({'jobs': jobs});
    result.addAll({'immigration': immigration});
    result.addAll({'healthcare': healthcare});
    result.addAll({'education': education});
    result.addAll({'transportation': transportation});

    return result;
  }

  factory ServiceProvidersModel.fromMap(Map<String, dynamic> map) {
    return ServiceProvidersModel(
      legal: map['legal'] ?? '',
      food: map['food'] ?? '',
      consulate: map['consulate'] ?? '',
      benefits: map['benefits'] ?? '',
      travel: map['travel'] ?? '',
      housing: map['housing'] ?? '',
      jobs: map['jobs'] ?? '',
      immigration: map['immigration'] ?? '',
      healthcare: map['healthcare'] ?? '',
      education: map['education'] ?? '',
      transportation: map['transportation'] ?? '',
    );
  }

  @override
  String toString() {
    return 'ServiceProvidersModel(legal: $legal, food: $food, consulate: $consulate, benefits: $benefits, travel: $travel, housing: $housing, jobs: $jobs, immigration: $immigration, healthcare: $healthcare, education: $education, transportation: $transportation)';
  }
}
