

import 'dart:ui';


import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

final themeModeNotifier = ValueNotifier<ThemeMode>(ThemeMode.system);


class Glass extends StatelessWidget {
  const Glass({super.key, required this.radius, required this.child});

  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0x33000000),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: const Color(0x33FFFFFF)),
          ),
          child: child,
        ),
      ),
    );
  }
}

class ThemeSwitcherButton extends StatefulWidget {
  const ThemeSwitcherButton({super.key});

  @override
  State<ThemeSwitcherButton> createState() => _ThemeSwitcherButtonState();
}

class _ThemeSwitcherButtonState extends State<ThemeSwitcherButton> {
  bool _pressed = false;

  static const _options = {
    ThemeMode.system: ('System', CupertinoIcons.circle_lefthalf_fill),
    ThemeMode.light: ('Light', CupertinoIcons.sun_max_fill),
    ThemeMode.dark: ('Dark', CupertinoIcons.moon_fill),
  };

  void _openMenu() {
    final top = MediaQuery.paddingOf(context).top + 64;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (dialogContext, _, __) {
        return Stack(
          children: [
            Positioned(
              top: top,
              right: 16,
              width: 190,
              child: Glass(
                radius: 24,
                child: Material(
                  type: MaterialType.transparency,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final entry in _options.entries)
                        InkWell(
                          onTap: () {
                            themeModeNotifier.value = entry.key;
                            Navigator.pop(dialogContext);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  entry.value.$2,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    entry.value.$1,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                if (themeModeNotifier.value == entry.key)
                                  const Icon(
                                    CupertinoIcons.checkmark_alt,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
      transitionBuilder: (context, animation, _, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            alignment: Alignment.topRight,
            scale: Tween(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: _openMenu,
      // Bubble effect on press
      child: AnimatedScale(
        scale: _pressed ? 1.25 : 1,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: Glass(
          radius: 24,
          child: SizedBox(
            width: 46,
            height: 46,
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: themeModeNotifier,
              builder: (context, mode, _) =>
                  Icon(_options[mode]!.$2, color: Colors.white, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}
