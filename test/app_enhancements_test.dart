import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chopchop_app/blocs/theme/theme_bloc.dart';
import 'package:chopchop_app/blocs/locale/locale_bloc.dart';
import 'package:chopchop_app/core/widgets/chopchop_logo_icon.dart';
import 'package:chopchop_app/core/animations/page_transitions.dart';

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
  });
}
