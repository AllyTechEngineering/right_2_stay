final Map<String, String> countryIsoCodes = {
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

String getCountryIsoCode(String countryName) {
  return countryIsoCodes[countryName] ?? 'US';
}