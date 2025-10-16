import 'package:flutter/widgets.dart';
import 'package:forui/forui.dart';

/// Global toaster service to show toasts from anywhere (e.g., API interceptors).
///
/// Usage:
/// - Ensure your app wraps MaterialApp with FToaster and sets
///   MaterialApp.navigatorKey = ToasterService.navigatorKey.
/// - Then call `ToasterService.showError('message')`.
class ToasterService {
  ToasterService._();

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static BuildContext? _context() {
    // Use the navigator's context; it must be a descendant of FToaster
    // (we wrap MaterialApp with FToaster in main.dart).
    return navigatorKey.currentContext;
  }

  /// Shows a persistent error toast (no auto-dismiss)
  static void showError(String message, {String title = 'Error'}) {
    final ctx = _context();
    if (ctx == null) return;
    Duration duration = const Duration(seconds: 5);
    showFToast(
      context: ctx,
      duration: duration, // no auto-dismiss
      icon: const Icon(FIcons.triangleAlert),
      title: Text(message),
      // ForUI FToast supports description; we keep it simple with title only.
    );
  }

  /// Shows a warning toast (auto-dismiss after a few seconds)
  static void showWarning(
    String message, {
    Duration duration = const Duration(seconds: 5),
  }) {
    final ctx = _context();
    if (ctx == null) return;
    showFToast(
      context: ctx,
      duration: duration,
      icon: const Icon(FIcons.triangleAlert),
      title: Text(message),
    );
  }

  /// Shows an informational toast (auto-dismiss)
  static void showInfo(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    final ctx = _context();
    if (ctx == null) return;
    showFToast(
      context: ctx,
      duration: duration,
      icon: const Icon(FIcons.info),
      title: Text(message),
    );
  }

  /// Shows a success toast (auto-dismiss)
  static void showSuccess(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    final ctx = _context();
    if (ctx == null) return;
    showFToast(
      context: ctx,
      duration: duration,
      icon: const Icon(FIcons.circleCheck),
      title: Text(message),
    );
  }
}
