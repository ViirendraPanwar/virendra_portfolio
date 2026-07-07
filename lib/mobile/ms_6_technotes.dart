import 'package:flutter/material.dart';

import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';
import '../widgets/animations.dart';

class MS6TechNotes extends StatelessWidget {
  const MS6TechNotes({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.technotesKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.technotesTitle,
                  description: DataValues.technotesDescription),
            ),
            const SizedBox(height: 30.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 200),
              child: ContainerCard().type3(
                image: 'flutter',
                title: DataValues.technotesOrg1Title,
                role: DataValues.technotesOrg1Role,
                years: DataValues.technotesOrg1Years,
                values: DataValues.technotesOrg1Vales,
                message: DataValues.lateNightStudentURL.toString(),
                url: DataValues.lateNightStudentURL,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 400),
              child: ContainerCard().type3(
                image: 'backend',
                title: DataValues.technotesOrg2Title,
                role: DataValues.technotesOrg2Role,
                years: DataValues.technotesOrg2Years,
                values: DataValues.technotesOrg2Vales,
                message: DataValues.technotesURL.toString(),
                url: DataValues.technotesURL,
                isButtonEnabled: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
