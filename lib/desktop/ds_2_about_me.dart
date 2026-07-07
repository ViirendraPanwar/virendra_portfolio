import 'package:flutter/material.dart';
import '../statics/key_holders.dart';
import '../statics/data_values.dart';
import '../widgets/text_pairs.dart';
import '../widgets/container_card.dart';
import '../widgets/frame_title.dart';
import '../widgets/animations.dart';

class DS2AboutMe extends StatelessWidget {
  const DS2AboutMe({super.key});

  Widget bio(BuildContext context) {
    return SizedBox(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FadeInSlide(
              duration: const Duration(milliseconds: 800),
              beginOffset: const Offset(-0.1, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextPairs().type1(
                    title: DataValues.aboutMeBiographyTitle,
                    description: DataValues.aboutMeBiographyDescription,
                  ),
                  const SizedBox(height: 40.0),
                ],
              ),
            ),
          ),
          SizedBox(width: MediaQuery.of(context).size.width * 0.08),
          Expanded(
            child: FadeInSlide(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextPairs().type1(
                    title: DataValues.aboutMeFullNameTitle,
                    description: DataValues.aboutMeFnLDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeGenderTitle,
                    description: DataValues.aboutMeGenderDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeDobTitle,
                    description: DataValues.aboutMeDobDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeLanguageTitle,
                    description: DataValues.aboutMeLanguageDescription,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: MediaQuery.of(context).size.width * 0.08),
          Expanded(
            child: FadeInSlide(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextPairs().type1(
                    title: DataValues.aboutMeNationalityTitle,
                    description: DataValues.aboutMeNationalityDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeWorkDomainTitle,
                    description: DataValues.aboutMeWorkDomainDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeHobbiesTitle,
                    description: DataValues.aboutMeHobbiesDescription,
                  ),
                  const SizedBox(height: 30.0),
                  TextPairs().type1(
                    title: DataValues.aboutMeGoalTitle,
                    description: DataValues.aboutMeGoalDescription,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget titles(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: FadeInSlide(
              duration: const Duration(milliseconds: 800),
              beginOffset: const Offset(0, 0.2),
              child: ContainerCard().type1(
                title: DataValues.aboutMeStudentTitle,
                description: DataValues.aboutMeStudentDescription,
                image: 'assets/icons/student.png',
                message: DataValues.linkedinURL.toString(),
                url: DataValues.linkedinURL,
              ),
            ),
          ),
          SizedBox(width: MediaQuery.of(context).size.width * 0.03),
          Expanded(
            child: FadeInSlide(
              duration: const Duration(milliseconds: 800),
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
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FadeInSlide(
              child: FrameTitle(
                  title: DataValues.aboutMeTitle,
                  description: DataValues.aboutMeDescription),
            ),
            const SizedBox(height: 60.0),
            bio(context),
            const SizedBox(height: 60.0),
            titles(context),
          ],
        ),
      ),
    );
  }
}
