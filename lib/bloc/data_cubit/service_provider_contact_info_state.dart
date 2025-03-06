part of 'service_provider_contact_info_cubit.dart';

class ServiceProviderContactInfoState extends Equatable {
  final List<ServiceProviderContactInfo> providers;
  final String searchQuery;
  final String typeFilter;

  const ServiceProviderContactInfoState({
    required this.providers,
    this.searchQuery = '',
    this.typeFilter = '',
  });

  ServiceProviderContactInfoState copyWith({
    List<ServiceProviderContactInfo>? providers,
    String? searchQuery,
    String? typeFilter,
  }) {
    return ServiceProviderContactInfoState(
      providers: providers ?? this.providers,
      searchQuery: searchQuery ?? this.searchQuery,
      typeFilter: typeFilter ?? this.typeFilter,
    );
  }

  @override
  List<Object> get props => [providers, searchQuery, typeFilter];
}
