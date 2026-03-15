import 'package:flutter/material.dart';
import '../../core/enums/screenshot_category.dart';

class DetailTopBar extends StatelessWidget {
  final ScreenshotCategory category;
  final VoidCallback onBack;
  final VoidCallback onMore;

  const DetailTopBar({
    super.key,
    required this.category,
    required this.onBack,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded,
                    color: Colors.white),
                onPressed: onBack,
              ),
              const Spacer(),

              // Category chip
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: category.color.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(category.icon, size: 14, color: Colors.white),
                    const SizedBox(width: 6),
                    Text(
                      category.displayName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onPressed: onMore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}