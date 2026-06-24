import 'dart:ui';

class LocalDetailsActions {
  final String icon;
  final String title;
  final VoidCallback onPressed;

  LocalDetailsActions({
    required this.onPressed,
    required this.icon,
    required this.title,
  });
}
