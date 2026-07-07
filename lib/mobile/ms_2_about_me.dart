import 'package:flutter/material.dart';

import '../statics/key_holders.dart';
import '../statics/data_values.dart';
import '../theme/app_theme.dart';
import '../widgets/text_pairs.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';

import '../widgets/animations.dart';

class MS2AboutMe extends StatelessWidget {
  const MS2AboutMe({super.key});

  Widget bio(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInSlide(
            child: TextPairs().type1(
              title: DataValues.aboutMeBiographyTitle,
              description: DataValues.aboutMeBiographyDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 100),
            child: TextPairs().type1(
              title: DataValues.aboutMeFullNameTitle,
              description: DataValues.aboutMeFullNameDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 200),
            child: TextPairs().type1(
              title: DataValues.aboutMeGenderTitle,
              description: DataValues.aboutMeGenderDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 300),
            child: TextPairs().type1(
              title: DataValues.aboutMeDobTitle,
              description: DataValues.aboutMeDobDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 400),
            child: TextPairs().type1(
              title: DataValues.aboutMeLanguageTitle,
              description: DataValues.aboutMeLanguageDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 500),
            child: TextPairs().type1(
              title: DataValues.aboutMeNationalityTitle,
              description: DataValues.aboutMeNationalityDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 600),
            child: TextPairs().type1(
              title: DataValues.aboutMeLocationTitle,
              description: DataValues.aboutMeLocationDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 700),
            child: TextPairs().type1(
              title: DataValues.aboutMeWorkDomainTitle,
              description: DataValues.aboutMeWorkDomainDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 800),
            child: TextPairs().type1(
              title: DataValues.aboutMeHobbiesTitle,
              description: DataValues.aboutMeHobbiesDescription,
            ),
          ),
          const SizedBox(height: 30.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 900),
            child: TextPairs().type1(
              title: DataValues.aboutMeGoalTitle,
              description: DataValues.aboutMeGoalDescription,
            ),
          ),
        ],
      ),
    );
  }

  Widget titles(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInSlide(
            beginOffset: const Offset(0, 0.2),
            child: ContainerCard().type1(
              title: DataValues.aboutMeStudentTitle,
              description: DataValues.aboutMeStudentDescription,
              image: 'assets/icons/student.png',
              message: DataValues.linkedinURL.toString(),
              url: DataValues.linkedinURL,
            ),
          ),
          const SizedBox(height: 20.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 200),
            beginOffset: const Offset(0, 0.2),
            child: ContainerCard().type1(
              title: DataValues.aboutMeDeveloperTitle,
              description: DataValues.aboutMeDeveloperDescription,
              image: 'assets/icons/developer.png',
              message: DataValues.linkedinURL.toString(),
              url: DataValues.linkedinURL,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      key: KeyHolders.aboutKey,
      width: double.infinity,
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.aboutMeTitle,
                  description: DataValues.aboutMeDescription),
            ),
            const SizedBox(height: 30.0),
            bio(context),
            const SizedBox(height: 30.0),
            titles(context),
          ],
        ),
      ),
    );
  }
}
