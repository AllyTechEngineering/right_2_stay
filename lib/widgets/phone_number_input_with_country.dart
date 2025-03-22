import 'package:flutter/material.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';

/// ISO code map (you can move this to a shared utility file later)
const Map<String, String> countryIsoCodes = {
  'USA': 'US',
  'Argentina': 'AR',
  'Bolivia': 'BO',
  'Chile': 'CL',
  'Colombia': 'CO',
  'Costa Rica': 'CR',
  'Cuba': 'CU',
  'Dominican Republic': 'DO',
  'Ecuador': 'EC',
  'El Salvador': 'SV',
  'Equatorial Guinea': 'GQ',
  'Guatemala': 'GT',
  'Honduras': 'HN',
  'Mexico': 'MX',
  'Nicaragua': 'NI',
  'Panama': 'PA',
  'Paraguay': 'PY',
  'Peru': 'PE',
  'Puerto Rico': 'PR',
  'Spain': 'ES',
  'Uruguay': 'UY',
  'Venezuela': 'VE',
};

class PhoneNumberInputWithCountry extends StatelessWidget {
  final TextEditingController phoneController;
  final String? selectedCountry;
  final void Function(String?) onCountryChanged;

  const PhoneNumberInputWithCountry({
    super.key,
    required this.phoneController,
    required this.selectedCountry,
    required this.onCountryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final String isoCode = countryIsoCodes[selectedCountry] ?? 'US';

    return Row(
      children: [
        // Country Dropdown
        Expanded(
          flex: 4,
          child: DropdownButtonFormField<String>(
            value: selectedCountry,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Phone Number Country',
              border: OutlineInputBorder(),
            ),
            items: countryIsoCodes.keys.map((String country) {
              return DropdownMenuItem<String>(
                value: country,
                child: Text(country),
              );
            }).toList(),
            onChanged: onCountryChanged,
          ),
        ),
        const SizedBox(width: 12),

        // Phone Input
        Expanded(
          flex: 6,
          child: TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              LibPhonenumberTextFormatter(
                country: CountryManager().countries.firstWhere(
                  (c) => c.countryCode == isoCode,
                  orElse: () => CountryWithPhoneCode.us(),
                ),
                phoneNumberType: PhoneNumberType.mobile,
                phoneNumberFormat: PhoneNumberFormat.international,
                inputContainsCountryCode: true,
              ),
            ],
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              hintText: 'e.g. +1 555 123 4567 or +52 55 1234 5678',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ],
    );
  }
}