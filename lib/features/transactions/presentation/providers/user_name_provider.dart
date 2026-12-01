import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _kUserNameKey = 'sakubuku_user_name';
const String kDefaultUserName = 'Yunita';

final userNameProvider =
    NotifierProvider<UserNameNotifier, String>(UserNameNotifier.new);

class UserNameNotifier extends Notifier<String> {
  @override
  String build() {
    _loadUserName();
    return kDefaultUserName;
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString(_kUserNameKey);
    if (savedName != null && savedName.trim().isNotEmpty) {
      state = savedName.trim();
    }
  }

  Future<void> updateUserName(String newName) async {
    final trimmed = newName.trim();
    final finalName = trimmed.isEmpty ? kDefaultUserName : trimmed;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUserNameKey, finalName);
    state = finalName;
  }
}