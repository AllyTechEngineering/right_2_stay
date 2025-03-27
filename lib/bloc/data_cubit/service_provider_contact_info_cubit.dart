// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:right_2_stay/bloc/data_repository/service_provider_contact_info_repository.dart';
// import 'package:right_2_stay/models/service_provider_contact_info.dart';

// part 'service_provider_contact_info_state.dart';

// class ServiceProviderContactInfoCubit
//     extends Cubit<ServiceProviderContactInfoState> {
//   final ServiceProviderContactInfoRepository repository;

//   ServiceProviderContactInfoCubit(
//       {ServiceProviderContactInfoRepository? repository})
//       : repository = repository ?? ServiceProviderContactInfoRepository.instance,
//         super(const ServiceProviderContactInfoState(providers: [])) {
//     loadProviders();
//   }

//   Future<void> loadProviders() async {
//     final providers = await repository.searchProviders();
//     emit(state.copyWith(providers: providers, typeFilter: '', stateFilter: ''));
//   }

//   Future<void> search({String typeFilter = '', String stateFilter = ''}) async {
//     final providers = await repository.searchProviders(
//       typeFilter: typeFilter,
//       stateFilter: stateFilter,
//     );
//     emit(state.copyWith(
//       providers: providers,
//       typeFilter: typeFilter,
//       stateFilter: stateFilter,
//     ));
//   }
// }
