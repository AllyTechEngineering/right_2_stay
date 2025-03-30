import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmergencyLifeline extends StatelessWidget {
  const EmergencyLifeline({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    final sizedBoxWidth = screenWidth * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white, // Background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(color: const Color(0xFFDAD5D5)), // Light border
        ),
        padding: EdgeInsets.all(8.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: EmergencyLifeWidget(iconSize: iconSize, sizedBoxWidth: sizedBoxWidth, localizations: localizations),
            ),
            SizedBox(
              height: sizeBoxHeight,
            ),
            EmergencyLifeTextWidget(localizations: localizations),
            SizedBox(height: sizeBoxHeight), // Space before button
            SizedBox(
              width: double.infinity, // Full width
              child: AddContactsWidget(localizations: localizations),
            ),
          ],
        ),
      ),
    );
  }
}

class EmergencyLifeTextWidget extends StatelessWidget {
  const EmergencyLifeTextWidget({
    super.key,
    required this.localizations,
  });

  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Text(
      //One tap alerts your emergency contacts and consular office that you are in danger or being detained. Your location is included for immediate response.
      localizations.emergency_lifeline_content_3,
      style: Theme.of(context).textTheme.bodySmall,
      softWrap: true,
      maxLines: 4,
      overflow: TextOverflow.ellipsis, // Ensures text wraps properly
    );
  }
}

class EmergencyLifeWidget extends StatelessWidget {
  const EmergencyLifeWidget({
    super.key,
    required this.iconSize,
    required this.sizedBoxWidth,
    required this.localizations,
  });

  final double iconSize;
  final double sizedBoxWidth;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(
          Icons.campaign,
          size: iconSize * 1.5,
          color: Colors.grey.shade700,
        ),
        SizedBox(width: sizedBoxWidth), // Space between icon and text
        Flexible(
          child: Text(
            '${localizations.emergency_lifeline_content_1} ${localizations.emergency_lifeline_content_2}',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.start,
            maxLines: 3,
            softWrap: true,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class AddContactsWidget extends StatelessWidget {
  const AddContactsWidget({
    super.key,
    required this.localizations,
  });

  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.of(context).pushReplacementNamed(
          '/addContacts',
        ); // Navigate to setup screen
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF147107), // Button color
        padding: EdgeInsets.all(8.0), // Padding
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
        ),
      ),
      child: Text(
        //Set Up Emergency Alerts
        localizations.emergency_lifeline_content_5,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class StatusBarWidget extends StatelessWidget {
  const StatusBarWidget({
    super.key,
    required this.sizeBoxHeight,
    required this.localizations,
  });

  final double sizeBoxHeight;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Flexible(
          child: LinearProgressIndicator(
            value: 0.3, // 30% completion
            backgroundColor: Color(0xFFE5F5E0), // Background color
            color: Color(0xFF147107), // Progress color
            minHeight: 8.0,
          ),
        ),
        SizedBox(width: sizeBoxHeight), // Space between progress bar and text
        Text(
          //Set Up
          "${localizations.emergency_lifeline_content_4} 30%", // 30% completion
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
