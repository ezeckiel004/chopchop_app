import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Events
abstract class LocaleEvent extends Equatable {
  const LocaleEvent();
  @override
  List<Object?> get props => [];
}

class ChangeLocaleEvent extends LocaleEvent {
  final Locale locale;
  const ChangeLocaleEvent(this.locale);
  @override
  List<Object?> get props => [locale];
}

class ToggleLocaleEvent extends LocaleEvent {}

// State
class LocaleState extends Equatable {
  final Locale locale;
  const LocaleState({this.locale = const Locale('fr')});

  bool get isFrench => locale.languageCode == 'fr';
  bool get isEnglish => locale.languageCode == 'en';

  LocaleState copyWith({Locale? locale}) {
    return LocaleState(locale: locale ?? this.locale);
  }

  @override
  List<Object?> get props => [locale];
}

// Bloc
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  static const String _prefKey = 'chopchop_locale_code';

  LocaleBloc() : super(const LocaleState()) {
    on<ChangeLocaleEvent>(_onChangeLocale);
    on<ToggleLocaleEvent>(_onToggleLocale);
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_prefKey);
      if (code == 'en') {
        add(const ChangeLocaleEvent(Locale('en')));
      } else if (code == 'fr') {
        add(const ChangeLocaleEvent(Locale('fr')));
      }
    } catch (_) {}
  }

  Future<void> _onChangeLocale(ChangeLocaleEvent event, Emitter<LocaleState> emit) async {
    emit(state.copyWith(locale: event.locale));
    _saveToPrefs(event.locale.languageCode);
  }

  Future<void> _onToggleLocale(ToggleLocaleEvent event, Emitter<LocaleState> emit) async {
    final next = state.locale.languageCode == 'fr' ? const Locale('en') : const Locale('fr');
    emit(state.copyWith(locale: next));
    _saveToPrefs(next.languageCode);
  }

  Future<void> _saveToPrefs(String code) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, code);
    } catch (_) {}
  }
}
