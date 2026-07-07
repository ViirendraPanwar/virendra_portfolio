import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'animations.dart';

class ButtonRectangle extends StatelessWidget {
  final String name;
  final VoidCallback onPressed;
  final Color color;
  final String message;

  const ButtonRectangle(
      {super.key,
      required this.name,
      required this.onPressed,
      required this.color,
      required this.message});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      child: HoverScale(
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: AppThemeData.textWhite,
            minimumSize: const Size(170.0, 50.0),
            padding: EdgeInsets.zero, // Important for InkWell to fill
            textStyle: Theme.of(context).textTheme.titleMedium,
            elevation: 0.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
          ).copyWith(
            overlayColor: MaterialStateProperty.all(Colors.transparent),
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(30.0),
            splashColor: Colors.white.withOpacity(0.2),
            highlightColor: Colors.white.withOpacity(0.1),
            child: Container(
              constraints: const BoxConstraints(minWidth: 170.0, minHeight: 50.0),
              alignment: Alignment.center,
              child: Text(name),
            ),
          ),
        ),
      ),
    );
  }
}
