import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  LocalStorageService(this._prefs);
  final SharedPreferences _prefs;

  static const String _readIdsKey = 'notice_101_read_ids';
  static const String _unreadIdsKey = 'notice_101_unread_override_ids';

  Set<String> getSavedReadIds() {
    return (_prefs.getStringList(_readIdsKey) ?? []).toSet();
  }

  Set<String> getSavedUnreadOverrideIds() {
    return (_prefs.getStringList(_unreadIdsKey) ?? []).toSet();
  }

  Future<void> setNoticeRead(String id, {required bool isRead}) async {
    final readSet = getSavedReadIds();
    final unreadSet = getSavedUnreadOverrideIds();

    if (isRead) {
      readSet.add(id);
      unreadSet.remove(id);
    } else {
      readSet.remove(id);
      unreadSet.add(id);
    }

    await _prefs.setStringList(_readIdsKey, readSet.toList());
    await _prefs.setStringList(_unreadIdsKey, unreadSet.toList());
  }

  Future<void> setAllRead(Iterable<String> allIds) async {
    final readSet = getSavedReadIds()..addAll(allIds);
    await _prefs.setStringList(_readIdsKey, readSet.toList());
    await _prefs.setStringList(_unreadIdsKey, []);
  }

  Future<void> clearAll() async {
    await _prefs.remove(_readIdsKey);
    await _prefs.remove(_unreadIdsKey);
  }
}
