import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:developer';

import '../theme/app_theme.dart';
import 'button_text.dart';

class ContainerCard {
  Widget type1({
    required String title,
    required String description,
    required String image,
    required String message,
    required Uri url,
  }) {
    return _ModernCard(
      title: title,
      onTap: () async {
        if (!await launchUrl(url)) {
          throw 'Could not launch $url';
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Image.asset(image, height: 60.0, width: 60.0),
          const SizedBox(height: 24.0),
          _AnimatedTitle(title: title),
          const SizedBox(height: 16.0),
          Text(
            description,
            style: AppThemeData.darkTheme.textTheme.labelLarge?.copyWith(
              height: 1.5,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget type2({
    required String image,
    required String title,
    required List<String> values,
    required String message,
    required Uri url,
  }) {
    return _ModernCard(
      title: title,
      onTap: () async {
        if (!await launchUrl(url)) {
          throw 'Could not launch $url';
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/$image.png',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.school_outlined,
                size: 60,
                color: AppThemeData.primaryColor.withOpacity(0.5),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _AnimatedTitle(title: title),
          const SizedBox(height: 16),
          _InfoRow(icon: Icons.school, text: values.isNotEmpty ? values[0] : ''),
          const SizedBox(height: 8),
          _InfoRow(
              icon: Icons.grade, text: values.length > 1 ? values[1] : ''),
          const SizedBox(height: 8),
          _InfoRow(
              icon: Icons.calendar_today,
              text: values.length > 2 ? values[2] : ''),
          const Spacer(),
        ],
      ),
    );
  }

  Widget type3({
    required String image,
    required String title,
    required String role,
    required String years,
    required String values,
    required String message,
    required Uri url,
    required bool isButtonEnabled,
  }) {
    final technologies = years.split('•').map((e) => e.trim()).toList();

    return _ModernCard(
      title: title,
      onTap: isButtonEnabled
          ? () async {
              if (!await launchUrl(url)) {
                throw 'Could not launch $url';
              }
            }
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppThemeData.backgroundGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(
                  'assets/images/$image.png',
                  width: 48,
                  height: 48,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.work_outline,
                    size: 48,
                    color: AppThemeData.primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AnimatedTitle(title: title),
                    Text(
                      role,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppThemeData.primaryColor.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            values,
            style: AppThemeData.darkTheme.textTheme.labelLarge?.copyWith(
              height: 1.5,
            ),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: technologies
                .map((tech) => _TechChip(label: tech))
                .toList(),
          ),
          const Spacer(),
          const SizedBox(height: 20),
          isButtonEnabled
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ButtonTextSmall(
                      text: 'View Project >>',
                      message: message,
                      url: url,
                    ),
                  ],
                )
              : Text(
                  'Coming soon...',
                  style: AppThemeData.darkTheme.textTheme.labelMedium?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppThemeData.textGreyDark,
                  ),
                ),
        ],
      ),
    );
  }

  Widget type4({
    required String image,
    required String title,
    required String message,
    required Uri url,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Tooltip(
          message: 'Visit $message',
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () async {
                if (!await launchUrl(url)) {
                  throw 'Could not launch $url';
                }
                log("Direct to: $url");
              },
              child: Text(
                message,
                style: TextStyle(
                  fontSize:
                      AppThemeData.darkTheme.textTheme.labelLarge!.fontSize,
                  fontWeight:
                      AppThemeData.darkTheme.textTheme.labelLarge!.fontWeight,
                  color: AppThemeData.textWhite,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ModernCard extends StatefulWidget {
  final Widget child;
  final String? title;
  final String? description;
  final String? image;
  final VoidCallback? onTap;

  const _ModernCard({
    required this.child,
    this.title,
    this.description,
    this.image,
    this.onTap,
  });

  @override
  State<_ModernCard> createState() => _ModernCardState();
}

class _ModernCardState extends State<_ModernCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.02 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: double.infinity),
            decoration: BoxDecoration(
              color: AppThemeData.cardGrey,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _isHovered
                    ? AppThemeData.primaryColor.withOpacity(0.5)
                    : Colors.transparent,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: _isHovered
                      ? AppThemeData.primaryColor.withOpacity(0.2)
                      : Colors.black.withOpacity(0.2),
                  blurRadius: _isHovered ? 20 : 10,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppThemeData.primaryColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppThemeData.darkTheme.textTheme.labelLarge?.copyWith(
              color: AppThemeData.textGreyLight,
            ),
          ),
        ),
      ],
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;

  const _TechChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppThemeData.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppThemeData.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: AppThemeData.primaryColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _AnimatedTitle extends StatelessWidget {
  final String title;

  const _AnimatedTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final isHovered = context.findAncestorStateOfType<_ModernCardState>()?._isHovered ?? false;
    
    return AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 200),
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: isHovered ? AppThemeData.primaryColor : AppThemeData.textWhite,
        fontFamily: 'Poppins',
      ),
      child: Text(title),
    );
  }
}
