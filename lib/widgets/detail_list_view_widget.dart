import 'package:flutter/material.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';

class DetailListViewWidget extends StatelessWidget {
  const DetailListViewWidget({super.key, required this.rights});

  final List<CardDetailModel> rights;

  @override
  Widget build(BuildContext context) {
    //final localizations = AppLocalizations.of(context)!;
    //final double screenWidth = MediaQuery.of(context).size.width;
    return ListView.builder(
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomDecorations.gradientContainer(context: context),
            child: ListTile(
              leading: Icon(item.icon, size: 40, color: Color(0xff09122C)),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff09122C),
                ),
              ),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<CardDetailScreen>(
                    builder:
                        (context) => CardDetailScreen(
                          title: item.title,
                          subtitle: item.subtitle,
                          content: item.content,
                        ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
