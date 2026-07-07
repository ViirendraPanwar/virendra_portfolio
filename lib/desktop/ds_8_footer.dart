import 'package:flutter/material.dart';
import '../statics/data_values.dart';
import '../widgets/animations.dart';

class DS8Footer extends StatelessWidget {
  const DS8Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Column(
        children: [
          const SizedBox(height: 40),
          FadeInSlide(
            delay: const Duration(milliseconds: 200),
            child: SelectableText(
              '${DataValues.appName} (v${DataValues.appVersion})',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 10),
          FadeInSlide(
            delay: const Duration(milliseconds: 400),
            child: Text(
              DataValues.builtWith,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 10),
          FadeInSlide(
            delay: const Duration(milliseconds: 600),
            child: Text(
              DataValues.copyright,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
