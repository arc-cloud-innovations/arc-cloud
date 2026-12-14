import 'package:flutter/foundation.dart';
import '../models/settings.dart';

class SettingsRepository extends ChangeNotifier {
  Settings _settings = Settings();

  Settings get settings => _settings;

  void toggleNotifications(bool enabled) {
    _settings.notificationsEnabled = enabled;
    notifyListeners();
  }
}