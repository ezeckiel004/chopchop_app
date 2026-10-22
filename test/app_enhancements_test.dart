import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chopchop_app/blocs/theme/theme_bloc.dart';
import 'package:chopchop_app/blocs/locale/locale_bloc.dart';
import 'package:chopchop_app/core/animations/animated_tab_stack.dart';
import 'package:chopchop_app/core/widgets/chopchop_logo_icon.dart';
import 'package:chopchop_app/core/widgets/custom_bottom_nav.dart';
import 'package:chopchop_app/core/animations/page_transitions.dart';
import 'package:chopchop_app/core/localization/app_localizations.dart';
import 'package:chopchop_app/core/theme/app_colors.dart';
import 'package:chopchop_app/core/theme/app_theme.dart';

void main() {
  group('ThemeBloc Tests', () {
    test('Initial theme state is light', () {
      final bloc = ThemeBloc();
      expect(bloc.state.themeMode, ThemeMode.light);
      expect(bloc.state.isDarkMode, false);
    });

    test('ToggleThemeEvent switches to dark mode and back', () async {
      final bloc = ThemeBloc();
      bloc.add(ToggleThemeEvent());
      await expectLater(
        bloc.stream,
        emits(const ThemeState(themeMode: ThemeMode.dark)),
      );
      expect(bloc.state.isDarkMode, true);

      bloc.add(ToggleThemeEvent());
      await expectLater(
        bloc.stream,
        emits(const ThemeState(themeMode: ThemeMode.light)),
      );
      expect(bloc.state.isDarkMode, false);
    });
  });

  group('LocaleBloc Tests', () {
    test('Initial locale is French (fr)', () {
      final bloc = LocaleBloc();
      expect(bloc.state.locale.languageCode, 'fr');
      expect(bloc.state.isFrench, true);
    });

    test('ToggleLocaleEvent switches from fr to en and back', () async {
      final bloc = LocaleBloc();
      bloc.add(ToggleLocaleEvent());
      await expectLater(
        bloc.stream,
        emits(const LocaleState(locale: Locale('en'))),
      );
      expect(bloc.state.isEnglish, true);

      bloc.add(ToggleLocaleEvent());
      await expectLater(
        bloc.stream,
        emits(const LocaleState(locale: Locale('fr'))),
      );
      expect(bloc.state.isFrench, true);
    });
  });

  group('Dark Mode & Light Mode Theme Adaptability Tests', () {
    testWidgets('AppColors resolves dynamically in Light Mode and Dark Mode',
        (tester) async {
      Color? resolvedLightCard;
      Color? resolvedLightBg;
      Color? resolvedDarkCard;
      Color? resolvedDarkBg;

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Theme(
            data: AppTheme.lightTheme,
            child: Builder(
              builder: (context) {
                resolvedLightCard = AppColors.card(context);
                resolvedLightBg = AppColors.bg(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(resolvedLightCard, Colors.white);
      expect(resolvedLightBg, AppColors.background);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Theme(
            data: AppTheme.darkTheme,
            child: Builder(
              builder: (context) {
                resolvedDarkCard = AppColors.card(context);
                resolvedDarkBg = AppColors.bg(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(resolvedDarkCard, AppColors.darkSurface);
      expect(resolvedDarkBg, AppColors.darkBackground);
    });
  });

  group('Localization Translation Tests', () {
    test('Translates keys accurately in French and English', () {
      final frLoc = AppLocalizations(const Locale('fr'));
      final enLoc = AppLocalizations(const Locale('en'));

      expect(frLoc.translate('nav_home'), 'Accueil');
      expect(enLoc.translate('nav_home'), 'Home');

      expect(frLoc.translate('nav_cart'), 'Panier');
      expect(enLoc.translate('nav_cart'), 'Cart');

      expect(frLoc.translate('cart_title'), 'Mon Panier');
      expect(enLoc.translate('cart_title'), 'My Cart');

      expect(frLoc.translate('dark_mode'), 'Mode Sombre');
      expect(enLoc.translate('dark_mode'), 'Dark Mode');
    });

    testWidgets('CustomBottomNav renders in English when locale is en',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: const [Locale('fr'), Locale('en')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            bottomNavigationBar: CustomBottomNav(
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
    });

    testWidgets('CustomBottomNav renders in French when locale is fr',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('fr'),
          supportedLocales: const [Locale('fr'), Locale('en')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(
            bottomNavigationBar: CustomBottomNav(
              currentIndex: 0,
              onTap: (_) {},
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('Accueil'), findsOneWidget);
    });
  });

  group('Logo & Page Transitions Widget Tests', () {
    testWidgets('ChopChopLogoIcon renders without throwing', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ChopChopLogoIcon(size: 64, withBackground: true),
          ),
        ),
      );

      expect(find.byType(ChopChopLogoIcon), findsOneWidget);
    });

    test('ChopChopPageTransitionsBuilder is defined and instantiable', () {
      const builder = ChopChopPageTransitionsBuilder();
      expect(builder, isA<PageTransitionsBuilder>());
    });

    testWidgets('AnimatedTabStack renders and switches tabs smoothly',
        (tester) async {
      int activeIndex = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: AnimatedTabStack(
                  index: activeIndex,
                  children: const [
                    Text('Tab 0 View'),
                    Text('Tab 1 View'),
                    Text('Tab 2 View'),
                  ],
                ),
                floatingActionButton: FloatingActionButton(
                  onPressed: () => setState(() => activeIndex = 1),
                  child: const Icon(Icons.arrow_forward),
                ),
              );
            },
          ),
        ),
      );

      expect(find.text('Tab 0 View'), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Tab 1 View'), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.text('Tab 1 View'), findsOneWidget);
    });
  });
}
