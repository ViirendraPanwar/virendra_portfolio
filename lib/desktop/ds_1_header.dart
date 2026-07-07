import 'package:flutter/material.dart';

import '../statics/data_values.dart';
import '../theme/app_theme.dart';
import '../widgets/nav_bar.dart';
import '../widgets/social_profiles.dart';
import '../widgets/animations.dart';

class DS1Header extends StatelessWidget {
  const DS1Header({super.key});

  List<Widget> headerData() {
    return [
      FadeInSlide(
        duration: const Duration(milliseconds: 1000),
        beginOffset: const Offset(-0.2, 0),
        child: ClipOval(
          child: SizedBox.fromSize(
            size: const Size.fromRadius(100),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
          ),
        ),
      ),
      const SizedBox(width: 60.0),
      Column(
        children: [
          FadeInSlide(
            duration: const Duration(milliseconds: 800),
            delay: const Duration(milliseconds: 200),
            child: SelectableText(
              DataValues.headerGreetings,
              style: AppThemeData.darkTheme.textTheme.headlineSmall,
            ),
          ),
          FadeInSlide(
            duration: const Duration(milliseconds: 800),
            delay: const Duration(milliseconds: 400),
            child: SelectableText(
              DataValues.headerName,
              style: AppThemeData.darkTheme.textTheme.displayMedium,
            ),
          ),
          FadeInSlide(
            duration: const Duration(milliseconds: 800),
            delay: const Duration(milliseconds: 600),
            child: SelectableText(
              DataValues.headerTitle,
              style: AppThemeData.darkTheme.textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: 20.0),
          const FadeInSlide(
            duration: Duration(milliseconds: 800),
            delay: Duration(milliseconds: 800),
            child: SocialProfiles(),
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Stack(
        children: [
          Padding(
              padding: const EdgeInsets.only(top: 60.0, bottom: 40.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: headerData(),
                  ),
                  const SizedBox(height: 60.0),
                  FadeInSlide(
                    duration: const Duration(milliseconds: 1000),
                    delay: const Duration(milliseconds: 1000),
                    beginOffset: const Offset(0, 0.2),
                    child: NavBar().desktopNavBar(context),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
