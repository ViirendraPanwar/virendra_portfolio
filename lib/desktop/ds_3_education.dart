import 'package:flutter/material.dart';

import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';

import '../widgets/animations.dart';

class DS3Education extends StatelessWidget {
  const DS3Education({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.educationKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.educationTitle,
                  description: DataValues.educationDescription),
            ),
            const SizedBox(height: 60.0),
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: FadeInSlide(
                      duration: const Duration(milliseconds: 800),
                      beginOffset: const Offset(0, 0.2),
                      child: ContainerCard().type2(
                        image: 'rgpv',
                        title: DataValues.educationOrg1Title,
                        values: [
                          DataValues.educationOrg1Course1Name,
                          DataValues.educationOrg1Course1Grade,
                          DataValues.educationOrg1Course1Year,
                        ],
                        message: DataValues.linkedinURL.toString(),
                        url: DataValues.linkedinURL,
                      ),
                    ),
                  ),
                  const SizedBox(width: 30),
                  Expanded(
                    child: FadeInSlide(
                      duration: const Duration(milliseconds: 800),
                      delay: const Duration(milliseconds: 200),
                      beginOffset: const Offset(0, 0.2),
                      child: ContainerCard().type2(
                        image: 'school',
                        title: 'Higher Secondary School',
                        values: [
                          DataValues.educationOrg1Course2Name,
                          DataValues.educationOrg1Course2Grade,
                          DataValues.educationOrg1Course2Year,
                        ],
                        message: DataValues.linkedinURL.toString(),
                        url: DataValues.linkedinURL,
                      ),
                    ),
                  ),
                  const SizedBox(width: 30),
                  Expanded(
                    child: FadeInSlide(
                      duration: const Duration(milliseconds: 800),
                      delay: const Duration(milliseconds: 400),
                      beginOffset: const Offset(0, 0.2),
                      child: ContainerCard().type2(
                        image: 'school', // assets/images/school.png
                        title: 'Secondary School',
                        values: [
                          DataValues.educationOrg1Course3Name,
                          DataValues.educationOrg1Course3Year,
                          DataValues.educationOrg1Course3Year2,
                        ],
                        message: DataValues.linkedinURL.toString(),
                        url: DataValues.linkedinURL,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
