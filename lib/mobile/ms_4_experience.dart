import 'package:flutter/material.dart';

import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';
import '../widgets/animations.dart';

class MS4Experience extends StatelessWidget {
  const MS4Experience({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.experienceKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.experienceTitle,
                  description: DataValues.experienceDescription),
            ),
            const SizedBox(height: 30.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 200),
              child: ContainerCard().type3(
                image: 'narma',
                title: DataValues.experienceOrg1Title,
                role: DataValues.experienceOrg1Role,
                years: DataValues.experienceOrg1Years,
                values: DataValues.experienceOrg1Vales,
                message: DataValues.linkedinURL.toString(),
                url: DataValues.linkedinURL,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 40.0),
          ],
        ),
      ),
    );
  }
}
