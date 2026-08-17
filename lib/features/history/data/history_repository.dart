import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../domain/history_item.dart';

class HistoryRepository {
  final SharedPreferences _prefs;

  HistoryRepository(this._prefs);

  List<HistoryItem> loadHistory() {
    final jsonList = _prefs.getStringList(AppConstants.keyHistory) ?? [];
    return jsonList.map((itemStr) => HistoryItem.fromJson(itemStr)).toList();
  }

  Future<void> saveHistory(List<HistoryItem> items) async {
    final jsonList = items.map((item) => item.toJson()).toList();
    await _prefs.setStringList(AppConstants.keyHistory, jsonList);
  }

  Future<void> addItem(HistoryItem item) async {
    final list = loadHistory();
    list.insert(0, item);
    // Keep last 100 entries max to preserve memory and speed
    if (list.length > 100) {
      list.removeLast();
    }
    await saveHistory(list);
  }

  Future<void> removeItem(String id) async {
    final list = loadHistory();
    list.removeWhere((item) => item.id == id);
    await saveHistory(list);
  }

  Future<void> clearAll() async {
    await _prefs.remove(AppConstants.keyHistory);
  }
}
