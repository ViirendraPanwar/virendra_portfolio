import 'package:flutter/material.dart';

import '../theme/responsive_screen_provider.dart';

class FrameTitle extends StatelessWidget {
  const FrameTitle({super.key, required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SelectableText(
            title,
            style: Theme.of(context).textTheme.displaySmall,
          ),
          Padding(
            padding: ResponsiveScreenProvider.isDesktopScreen(context)
                ? const EdgeInsets.symmetric(horizontal: 160.0, vertical: 10.0)
                : const EdgeInsets.symmetric(vertical: 10.0),
            child: SelectableText(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
        ],
      ),
    );
  }
}
