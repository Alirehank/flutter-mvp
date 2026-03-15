import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/enums/screenshot_category.dart';
import '../helpers/screenshot_actions.dart';
import '../viewmodels/detail_viewmodel.dart';
import '../widgets/detailed_bottom_bar.dart';
import '../widgets/detailed_top_bar.dart';

class DetailView extends StatelessWidget {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DetailViewModel>();
    final ss = vm.screenshot;
    final cat = ScreenshotCategory.fromDisplayName(ss.category);

    return Scaffold(
      backgroundColor: Colors.black,
      body: vm.isProcessing
          ? const Center(
          child: CircularProgressIndicator(color: Colors.white))
          : Stack(
        children: [
          // ── Full-screen image ──
          Positioned.fill(
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 5,
              child: Hero(
                tag: 'screenshot_${ss.imagePath}',
                child: Center(
                  child: Image.file(
                    File(ss.imagePath),
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image_rounded,
                            size: 64, color: Colors.grey[600]),
                        const SizedBox(height: 8),
                        Text('Image not available',
                            style:
                            TextStyle(color: Colors.grey[500])),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Top bar ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DetailTopBar(
              category: cat,
              onBack: () => Navigator.pop(context),
              onMore: () =>
                  ScreenshotActions.showOptionsSheet(context, vm),
            ),
          ),

          // ── Bottom bar ──
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: DetailBottomBar(
              screenshot: ss,
              onShare: () =>
                  ScreenshotActions.share(context, ss.imagePath),
              onMove: () =>
                  ScreenshotActions.showMoveDialog(context, vm),
              onDelete: () =>
                  ScreenshotActions.confirmDelete(context, vm),
            ),
          ),
        ],
      ),
    );
  }
}