import 'package:cupertino_bottom_nav_bar/cupertino_bottom_nav_bar.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'theme_switcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const ExampleApp());
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Liquid Glass Example',
          themeMode: mode,
          theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
          darkTheme: ThemeData(useMaterial3: true, brightness: Brightness.dark),
          home: const DemoHomePage(),
        );
      },
    );
  }
}

class DemoHomePage extends StatefulWidget {
  const DemoHomePage({super.key});

  @override
  State<DemoHomePage> createState() => _DemoHomePageState();
}

class _DemoHomePageState extends State<DemoHomePage> {
  int _currentIndex = 0;

  final _items = [
    AppGlassNavigationItem(icon: Icons.home_rounded, label: 'Home'),
    AppGlassNavigationItem(icon: Icons.chat_rounded, label: 'Chat'),
    AppGlassNavigationItem(icon: Icons.settings_rounded, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final style = AppGlassNavigationStyle.fromTheme(Theme.of(context)).copyWith(
      bottomInset: MediaQuery.viewPaddingOf(context).bottom + 14,
      topInset: 14,
      foregroundColor: Colors.white,
      selectedForegroundColor: Colors.white,
      surfaceColor: const Color(0x33000000),
      selectedSurfaceColor: const Color(0x40FFFFFF),
      heldSurfaceColor: const Color(0x14FFFFFF),
      outlineColor: const Color(0x33FFFFFF),
      highlightColor: Colors.transparent,
      shadowColor: Colors.transparent,
      heldShadowColor: Colors.transparent,
      blurSigma: 2,
      refractionStrength: 0.5,
      refractionEdge: 16,
      magnification: 1.18,
      pressedScale: 1.3,
      pressureStretch: 0.12,
      heldBarScale: 1.04,
      heldBlurSigma: 0,
      heldSelectionVerticalInset: 0,
      scrubMotionStretch: 0.3,
      scrubMotionFlattening: 0.1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        extendBody: true,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/background.jpg',
                fit: BoxFit.cover,
                color: isDark ? const Color(0x99000000) : null,
                colorBlendMode: BlendMode.darken,
              ),
            ),

            // Glass theme button, visible on every tab
            Positioned(
              top: MediaQuery.paddingOf(context).top + 10,
              right: 16,
              child: const ThemeSwitcherButton(),
            ),
          ],
        ),
        bottomNavigationBar: CustomGlassNavigationDockWidget(
          selectedIndex: _currentIndex,
          onItemSelected: (index) => setState(() => _currentIndex = index),
          preferNative: false,
          style: style,
          items: _items,
        ),
      ),
    );
  }
}
