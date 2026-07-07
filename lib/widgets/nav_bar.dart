import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../statics/data_values.dart';
import '../statics/key_holders.dart';
import '../theme/app_theme.dart';
import 'button_rectangle.dart';
import 'button_text.dart';
import 'animations.dart';
import 'contact_popup.dart';

class NavBar {
  Widget desktopNavBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        HoverScale(
          child: ButtonTextLarge(
            text: DataValues.navBarAboutMe,
            onPressed: () => Scrollable.ensureVisible(
              KeyHolders.aboutKey.currentContext!,
              duration: const Duration(milliseconds: 1000),
            ),
            message: 'Go to ${DataValues.navBarAboutMe} section',
          ),
        ),
        const SizedBox(width: 20.0),
        HoverScale(
          child: ButtonTextLarge(
            text: DataValues.navBarEducation,
            onPressed: () => Scrollable.ensureVisible(
              KeyHolders.educationKey.currentContext!,
              duration: const Duration(milliseconds: 1000),
            ),
            message: 'Go to ${DataValues.navBarEducation} section',
          ),
        ),
        const SizedBox(width: 20.0),
        HoverScale(
          child: ButtonTextLarge(
            text: DataValues.navBarExperience,
            onPressed: () => Scrollable.ensureVisible(
              KeyHolders.experienceKey.currentContext!,
              duration: const Duration(milliseconds: 1000),
            ),
            message: 'Go to ${DataValues.navBarExperience} section',
          ),
        ),
        const SizedBox(width: 20.0),
        HoverScale(
          child: ButtonRectangle(
              name: DataValues.navBarContactMe,
              onPressed: () => ContactPopup.show(context),
              color: AppThemeData.buttonPrimary,
              message: 'Open ${DataValues.navBarContactMe}'),
        ),
        const SizedBox(width: 20.0),
        HoverScale(
          child: ButtonRectangle(
              name: DataValues.navBarResume,
              onPressed: () async {
                if (!await launchUrl(DataValues.resumeURL)) {
                  throw 'Could not launch ${DataValues.resumeURL}';
                }
              },
              color: AppThemeData.buttonPrimary,
              message: 'Go to My ${DataValues.navBarResume}'),
        )
      ],
    );
  }

  Widget mobileNavBar(BuildContext context) {
    Widget miniHeader() {
      return Column(
        children: [
          FadeInSlide(
            duration: const Duration(milliseconds: 1000),
            beginOffset: const Offset(0, -0.2),
            child: ClipOval(
              child: SizedBox.fromSize(
                size: const Size.fromRadius(60.0), // Image radius
                child: Image.asset('assets/images/logo.png', fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 200),
            child: SelectableText(
              DataValues.headerName,
              style: TextStyle(
                color: AppThemeData.textPrimary,
                fontSize: AppThemeData.darkTheme.textTheme.titleLarge?.fontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          FadeInSlide(
            delay: const Duration(milliseconds: 400),
            child: SelectableText(
              DataValues.headerTitle,
              style: AppThemeData.darkTheme.textTheme.labelLarge,
            ),
          ),
        ],
      );
    }

    return Drawer(
      backgroundColor: AppThemeData.backgroundBlack,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        children: [
          const SizedBox(height: 60.0),
          miniHeader(),
          const SizedBox(height: 20.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 500),
            child: ButtonTextLarge(
              text: DataValues.navBarAboutMe,
              onPressed: () => {
                Navigator.pop(KeyHolders.scaffoldKey.currentContext!),
                Scrollable.ensureVisible(
                  KeyHolders.aboutKey.currentContext!,
                  duration: const Duration(milliseconds: 1000),
                )
              },
              message: 'Go to ${DataValues.navBarAboutMe} section',
            ),
          ),
          const SizedBox(height: 20.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 600),
            child: ButtonTextLarge(
              text: DataValues.navBarEducation,
              onPressed: () => {
                Navigator.pop(KeyHolders.scaffoldKey.currentContext!),
                Scrollable.ensureVisible(
                  KeyHolders.educationKey.currentContext!,
                  duration: const Duration(milliseconds: 1000),
                )
              },
              message: 'Go to ${DataValues.navBarEducation} section',
            ),
          ),
          const SizedBox(height: 20.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 700),
            child: ButtonTextLarge(
              text: DataValues.navBarExperience,
              onPressed: () => {
                Navigator.pop(KeyHolders.scaffoldKey.currentContext!),
                Scrollable.ensureVisible(
                  KeyHolders.experienceKey.currentContext!,
                  duration: const Duration(milliseconds: 1000),
                )
              },
              message: 'Go to ${DataValues.navBarExperience} section',
            ),
          ),
          const SizedBox(height: 20.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 800),
            child: ButtonRectangle(
                name: DataValues.navBarResume,
                onPressed: () async {
                  if (!await launchUrl(DataValues.resumeURL)) {
                    throw 'Could not launch ${DataValues.resumeURL}';
                  }
                },
                color: AppThemeData.buttonPrimary,
                message: 'Go to My ${DataValues.navBarResume}'),
          ),
          const SizedBox(height: 10.0),
          FadeInSlide(
            delay: const Duration(milliseconds: 900),
            child: ButtonRectangle(
                name: DataValues.navBarContactMe,
                onPressed: () {
                  Navigator.pop(KeyHolders.scaffoldKey.currentContext!);
                  ContactPopup.show(context);
                },
                color: AppThemeData.buttonPrimary,
                message: 'Open ${DataValues.navBarContactMe}'),
          ),
        ],
      ),
    );
  }
}
