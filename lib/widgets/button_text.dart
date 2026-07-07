import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:virendra_panwar/theme/app_theme.dart';
import 'dart:developer';

import '../widgets/animations.dart';

class ButtonTextLarge extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final String message;

  const ButtonTextLarge(
      {super.key,
      required this.text,
      required this.onPressed,
      required this.message});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      child: HoverScale(
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            text,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}

class ButtonTextSmall extends StatelessWidget {
  final String text;
  final String message;
  final Uri url;

  const ButtonTextSmall(
      {super.key, required this.text, required this.message, required this.url});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      child: InkWell(
        onTap: () async {
          if (!await launchUrl(url)) {
            throw 'Could not launch $url';
          }
          log("Direct to: $url");
        },
        borderRadius: BorderRadius.circular(4.0),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppThemeData.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ),
    );
  }
}
