import 'package:flutter/foundation.dart';
import '../../domain/entities/screenshot_entity.dart';
import '../../domain/usecases/delete_screenshot_usecase.dart';
import '../../domain/usecases/move_screenshot_usecase.dart';

class DetailViewModel extends ChangeNotifier {
  final DeleteScreenshotUseCase _delete;
  final MoveScreenshotUseCase _move;

  DetailViewModel({
    required ScreenshotEntity screenshot,
    required DeleteScreenshotUseCase delete,
    required MoveScreenshotUseCase move,
  })  : _screenshot = screenshot,
        _delete = delete,
        _move = move;

  // ── State ──
  ScreenshotEntity _screenshot;
  bool _isProcessing = false;

  ScreenshotEntity get screenshot => _screenshot;
  bool get isProcessing => _isProcessing;

  // ── Actions ──

  Future<bool> deleteScreenshot() async {
    final id = _screenshot.id;
    if (id == null) return false;
    _isProcessing = true;
    notifyListeners();

    try {
      await _delete(id);
      _isProcessing = false;
      notifyListeners();
      return true;
    } catch (_) {
      _isProcessing = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> moveToCategory(String newCategory) async {
    final id = _screenshot.id;
    if (id == null) return false;
    _isProcessing = true;
    notifyListeners();

    try {
      await _move(id, newCategory);
      _screenshot = _screenshot.copyWith(category: newCategory);
      _isProcessing = false;
      notifyListeners();
      return true;
    } catch (_) {
      _isProcessing = false;
      notifyListeners();
      return false;
    }
  }
}