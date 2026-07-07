import 'package:flutter/material.dart';
import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';
import '../widgets/animations.dart';

class MS5Volunteering extends StatelessWidget {
  const MS5Volunteering({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.volunteeringKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.volunteeringTitle,
                  description: DataValues.volunteeringDescription),
            ),
            const SizedBox(height: 30.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 100),
              child: ContainerCard().type3(
                image: 'friendever',
                title: DataValues.volunteeringOrg1Title,
                role: DataValues.volunteeringOrg1Role,
                years: DataValues.volunteeringOrg1Years,
                values: DataValues.volunteeringOrg1Vales,
                message: DataValues.linkedinURL.toString(),
                url: DataValues.friendEver,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 200),
              child: ContainerCard().type3(
                image: 'geeta_gyan',
                title: DataValues.volunteeringOrg3Title,
                role: DataValues.volunteeringOrg3Role,
                years: DataValues.volunteeringOrg3Years,
                values: DataValues.volunteeringOrg3Vales,
                message: DataValues.linkedinURL.toString(),
                url: DataValues.geetaGyan,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 300),
              child: ContainerCard().type3(
                image: 'carelinker',
                title: DataValues.volunteeringOrg2Title,
                role: DataValues.volunteeringOrg2Role,
                years: DataValues.volunteeringOrg2Years,
                values: DataValues.volunteeringOrg2Vales,
                message: DataValues.linkedinURL.toString(),
                url: DataValues.careLinker,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 400),
              child: ContainerCard().type3(
                image: 'keepsake_ai',
                title: DataValues.volunteeringOrg4Title,
                role: DataValues.volunteeringOrg4Role,
                years: DataValues.volunteeringOrg4Years,
                values: DataValues.volunteeringOrg4Vales,
                message: DataValues.linkedinURL.toString(),
                url: DataValues.keepsakeAi,
                isButtonEnabled: true,
              ),
            ),
            const SizedBox(height: 20.0),
            FadeInSlide(
              delay: const Duration(milliseconds: 500),
              child: ContainerCard().type3(
                image: 'sd_electrical',
                title: DataValues.volunteeringOrg5Title,
                role: DataValues.volunteeringOrg5Role,
                years: DataValues.volunteeringOrg5Years,
                values: DataValues.volunteeringOrg5Vales,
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
