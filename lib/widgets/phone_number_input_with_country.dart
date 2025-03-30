import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/get_phone_prefix_for_country.dart';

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

class PhoneNumberInputWithCountry extends StatefulWidget {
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
  State<PhoneNumberInputWithCountry> createState() =>
      _PhoneNumberInputWithCountryState();
}

class _PhoneNumberInputWithCountryState
    extends State<PhoneNumberInputWithCountry> {
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    //final double screenWidth = MediaQuery.of(context).size.width;
    final String selectedCountry = widget.selectedCountry ?? 'USA';
    final String isoCode = countryIsoCodes[selectedCountry] ?? 'US';

    return Column(
      children: [
        // Country Dropdown
        DropdownButtonFormField<String>(
          value: selectedCountry,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: localizations.add_emergency_contact_consulate_country,
            labelStyle: TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            border: OutlineInputBorder(),
          ),
          items:
              countryIsoCodes.keys.map((country) {
                return DropdownMenuItem<String>(
                  value: country,
                  child: Text(
                    country,
                    style: TextStyle(
                      fontFamily: 'Open Sans',
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
          onChanged: widget.onCountryChanged,
        ),
        const SizedBox(width: 12),
        SizedBox(height: 8.0),
        // Phone Input
        TextField(
          controller: widget.phoneController,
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
          decoration: InputDecoration(
            labelText: localizations.add_emergency_contact_phone,
            labelStyle: TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            hintText:
                '$selectedCountry ${getPhonePrefixForCountry(widget.selectedCountry)}',
            hintStyle: TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            border: OutlineInputBorder(),
          ),
          style: const TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
