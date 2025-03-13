import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
// import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/screens/service_provider_contact_screen.dart'
    as UrlLauncherHelper;
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/url_view_widget.dart';

class KnowYourRightsScreen extends StatelessWidget {
  const KnowYourRightsScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final List<CardDetailModel> rights = [
      CardDetailModel(
        title: 'You Or Loved One Detained',
        subtitle: 'TBD',
        icon: Icons.person,
        content:
            'https://immigrantjustice.org/know-your-rights/what-do-if-you-or-loved-one-detained', // this is the url
      ),
      CardDetailModel(
        title: 'Mass Deportation Threats',
        subtitle: 'TBD',
        icon: Icons.dangerous,
        content:
            'https://immigrantjustice.org/know-your-rights/mass-deportation-threats',
      ),
      CardDetailModel(
        title: 'You Encounter ICE',
        subtitle: 'TBD',
        icon: Icons.gavel_sharp,
        content: 'https://immigrantjustice.org/know-your-rights/ice-encounter',
      ),
      CardDetailModel(
        title: 'Avoid Immigration Scams',
        subtitle: 'TBD',
        icon: Icons.park_outlined,
        content:
            'https://immigrantjustice.org/know-your-rights/avoid-immigration-fraud',
      ),
      CardDetailModel(
        title: 'Plan Ahead in the Event of Deportation',
        subtitle: 'TBD',
        icon: Icons.directions_run,
        content: 'https://immigrantjustice.org/kyr/family-protection-planning',
      ),
      CardDetailModel(
        title: 'Parole-In-Place for Family of U.S. Citizens',
        subtitle: 'TBD',
        icon: Icons.gavel_rounded,
        content:
            'https://immigrantjustice.org/know-your-rights/parole-in-place-spouses-and-stepchildren',
      ),
      CardDetailModel(
        title: 'DACA FAQ',
        subtitle: 'TBD',
        icon: Icons.gavel_rounded,
        content:
            'https://immigrantjustice.org/know-your-rights/deferred-action-childhood-arrivals-daca-frequently-asked-questions',
      ),
      CardDetailModel(
        title: 'Asylum & TPS FAQ',
        subtitle: 'TBD',
        icon: Icons.gavel_rounded,
        content:
            'https://immigrantjustice.org/know-your-rights/asylum-temporary-protected-status-should-i-apply-one-or-other-or-both',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.your_rights_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
          },
        ),
      ),
      body: Stack(
        children: [
          // Background image fills the entire body.
          Positioned.fill(
            child: Image.asset(
              'assets/images/statue_liberty.png',
              fit: BoxFit.cover,
            ),
          ),
          UrlViewWidget(rights: rights),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.knowYourRights,
      ),
    );
  }
}

class DetailListViewWidget extends StatelessWidget {
  const DetailListViewWidget({super.key, required this.rights});

  final List<CardDetailModel> rights;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomDecorations.gradientContainer(isActive: true),
            child: ListTile(
              leading: Icon(item.icon, size: 40),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                await UrlLauncherHelper.tryLaunchAction(
                  () => UrlLauncherHelper.launchWebsite(item.content),
                  context,
                  'Could not launch website',
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder:
                //         (context) => CardDetailScreen(
                //           title: item.title,
                //           subtitle: item.subtitle,
                //           content: item.content,
                //         ),
                //   ),
                // );
              },
            ),
          ),
        );
      },
    );
  }
}
