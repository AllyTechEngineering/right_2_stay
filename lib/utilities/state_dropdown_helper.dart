import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class StateDropdownHelper {
  static List<DropdownMenuItem<String>> buildLocalizedStateDropdownItems(
    BuildContext context,
  ) {
    final localizations = AppLocalizations.of(context)!;

    // Define a map where the key is the state code or identifier, and value is the localization key
    final states = <String, String>{
      'Alabama': localizations.state_alabama,
      'Alaska': localizations.state_alaska,
      'Arizona': localizations.state_arizona,
      'Arkansas': localizations.state_arkansas,
      'California': localizations.state_california,
      'Colorado': localizations.state_colorado,
      'Connecticut': localizations.state_connecticut,
      'Delaware': localizations.state_delaware,
      'Florida': localizations.state_florida,
      'Georgia': localizations.state_georgia,
      'Hawaii': localizations.state_hawaii,
      'Idaho': localizations.state_idaho,
      'Illinois': localizations.state_illinois,
      'Indiana': localizations.state_indiana,
      'Iowa': localizations.state_iowa,
      'Kansas': localizations.state_kansas,
      'Kentucky': localizations.state_kentucky,
      'Louisiana': localizations.state_louisiana,
      'Maine': localizations.state_maine,
      'Maryland': localizations.state_maryland,
      'Massachusetts': localizations.state_massachusetts,
      'Michigan': localizations.state_michigan,
      'Minnesota': localizations.state_minnesota,
      'Mississippi': localizations.state_mississippi,
      'Missouri': localizations.state_missouri,
      'Montana': localizations.state_montana,
      'Nebraska': localizations.state_nebraska,
      'Nevada': localizations.state_nevada,
      'New Hampshire': localizations.state_new_hampshire,
      'New Jersey': localizations.state_new_jersey,
      'New Mexico': localizations.state_new_mexico,
      'New York': localizations.state_new_york,
      'North Carolina': localizations.state_north_carolina,
      'North Dakota': localizations.state_north_dakota,
      'Ohio': localizations.state_ohio,
      'Oklahoma': localizations.state_oklahoma,
      'Oregon': localizations.state_oregon,
      'Pennsylvania': localizations.state_pennsylvania,
      'Rhode Island': localizations.state_rhode_island,
      'South Carolina': localizations.state_south_carolina,
      'South Dakota': localizations.state_south_dakota,
      'Tennessee': localizations.state_tennessee,
      'Texas': localizations.state_texas,
      'Utah': localizations.state_utah,
      'Vermont': localizations.state_vermont,
      'Virginia': localizations.state_virginia,
      'Washington': localizations.state_washington,
      'West Virginia': localizations.state_west_virginia,
      'Wisconsin': localizations.state_wisconsin,
      'Wyoming': localizations.state_wyoming,
    };

    return [
      DropdownMenuItem<String>(
        value: null,
        child: Text(localizations.service_providers_state_none),
      ),
      ...states.entries.map((entry) {
        return DropdownMenuItem<String>(
          value: entry.key,
          child: Text(
            entry.value,
            style: Theme.of(context).textTheme.titleSmall,
          ),
        );
      }),
    ];
  }
}
