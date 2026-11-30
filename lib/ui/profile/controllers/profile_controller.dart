import 'package:flutter/cupertino.dart';

import '../../../core/storage/preferences_service.dart';
import '../../../entities/profile.dart';
import '../../../modules/profile/profile_failure.dart';
import '../../../modules/profile/usecases/get_profile_usecase.dart';

/// Manages the saved shop profile, theme, and language.
class ProfileController with ChangeNotifier {
  Profile? _profile;
  final PreferencesService preferences;
  final GetProfileUsecase _getProfileUsecase;

  /// Creates a controller with saved preferences and profile loading.
  ProfileController({
    required this.preferences,
    required GetProfileUsecase getProfileUsecase,
  }) : _getProfileUsecase = getProfileUsecase;

  bool _isDark = false;
  Locale _locale = const Locale('pt');

  /// Whether the dark theme is selected.
  bool get isDark => _isDark;

  /// The language selected in the app.
  Locale get locale => _locale;

  /// The loaded shop profile, if available.
  Profile? get profile => _profile;

  /// The latest failure while loading the profile.
  ProfileFailure? error;

  /// Loads the saved theme and language preferences.
  void loadTheme() {
    _isDark = preferences.getTheme();
    _locale = Locale(preferences.getLanguage());
  }

  /// Saves the selected theme.
  Future<void> setDarkMode(bool value) async {
    _isDark = value;
    await preferences.saveTheme(_isDark);
    notifyListeners();
  }

  /// Saves the selected language.
  Future<void> setLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    await preferences.saveLanguage(languageCode);
    notifyListeners();
  }

  /// Loads the saved shop profile.
  Future<void> loadProfile() async {
    error = null;

    try {
      final result = await _getProfileUsecase();

      result.fold(
        (failure) {
          error = failure;
        },
        (data) {
          _profile = data;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = ProfileFailure.loadFailed;
    } finally {
      notifyListeners();
    }
  }
}
