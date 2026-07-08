import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import '../widgets/frame_title.dart';
import '../widgets/social_profiles.dart';
import '../widgets/animations.dart';

class DS7Contact extends StatelessWidget {
  const DS7Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.contactKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.contactTitle,
                  description: DataValues.contactDescription),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 200),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SelectableText(DataValues.contactBanner,
                      style: TextStyle(
                        fontSize: AppThemeData
                            .darkTheme.textTheme.titleMedium!.fontSize,
                        fontWeight: AppThemeData
                            .darkTheme.textTheme.titleLarge!.fontWeight,
                        color: AppThemeData.textWhite,
                      )),
                  const SizedBox(width: 5.0),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () {
                        Clipboard.setData(
                          const ClipboardData(text: DataValues.contactEmail),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                            'Email successfully copied to clipboard',
                            textAlign: TextAlign.center,
                            style: AppThemeData.darkTheme.textTheme.bodyLarge,
                          ),
                          duration: const Duration(seconds: 2),
                        ));
                      },
                      child: Tooltip(
                        message: 'Click to copy email to clipboard',
                        child: Text(
                          DataValues.contactEmail,
                          style: TextStyle(
                            fontSize: AppThemeData
                                .darkTheme.textTheme.titleMedium!.fontSize,
                            fontWeight: AppThemeData
                                .darkTheme.textTheme.titleLarge!.fontWeight,
                            color: AppThemeData.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 40.0,
            ),
            const FadeInSlide(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 400),
              child: SocialProfiles(),
            ),
            const SizedBox(
              height: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}
