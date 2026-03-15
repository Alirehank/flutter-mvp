import 'package:flutter/material.dart';
import 'package:provider/provider.dart' hide Locator;

import '../../core/enums/screenshot_category.dart';
import '../../di/locator.dart';
import '../../domain/entities/screenshot_entity.dart';
import '../helpers/date_formatter.dart';
import '../viewmodels/category_viewmodel.dart';
import '../viewmodels/detail_viewmodel.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/screenshot_tile.dart';
import 'details_view.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  Future<void> _openDetail(
      BuildContext context,
      ScreenshotEntity entity,
      CategoryViewModel catVm,
      ) async {
    final loc = Locator.instance;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) => DetailViewModel(
            screenshot: entity,
            delete: loc.deleteScreenshot,
            move: loc.moveScreenshot,
          ),
          child: const DetailView(),
        ),
      ),
    );
    catVm.loadScreenshots();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CategoryViewModel>();
    final cat = ScreenshotCategory.fromDisplayName(vm.category);

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: cat.color,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding:
              const EdgeInsets.only(left: 56, bottom: 16, right: 16),
              title: Text(vm.category,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [cat.color, cat.color.withOpacity(0.7)],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: vm.isLoading
            ? const Center(child: CircularProgressIndicator())
            : vm.screenshots.isEmpty
            ? EmptyStateView(category: vm.category)
            : RefreshIndicator(
          onRefresh: vm.refresh,
          child: GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(12),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.65,
            ),
            itemCount: vm.screenshots.length,
            itemBuilder: (_, i) {
              final item = vm.screenshots[i];
              return ScreenshotTile(
                imagePath: item.imagePath,
                dateLabel:
                DateFormatter.short(item.dateScanned),
                onTap: () => _openDetail(context, item, vm),
              );
            },
          ),
        ),
      ),
    );
  }
}