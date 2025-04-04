import 'package:flutter/material.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;

  const CustomAppBarWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/dark_sky_background.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: AppBar(
        toolbarHeight: screenHeight * 0.10,
        iconTheme: IconThemeData(size: screenWidth * 0.08),
        title: Text(
          title,
          softWrap: true,
          textAlign: TextAlign.center,
          maxLines: null,
          overflow: TextOverflow.visible,
        ),
        actions: const [LanguageToggleButton()],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
