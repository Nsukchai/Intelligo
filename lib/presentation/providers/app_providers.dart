import 'package:flutter_riverpod/flutter_riverpod.dart';

// Sprint 2: will be replaced by drift-backed providers
final selectedSpeciesProvider = StateProvider<String>((ref) => 'pig');
final selectedSexProvider = StateProvider<String>((ref) => 'male');
final selectedViewProvider = StateProvider<String>((ref) => 'left');
final selectedTempLevelProvider = StateProvider<int>((ref) => 0);

final regionColorsProvider =
    StateNotifierProvider<RegionColorsNotifier, Map<String, int>>((ref) {
  return RegionColorsNotifier();
});

class RegionColorsNotifier extends StateNotifier<Map<String, int>> {
  RegionColorsNotifier() : super({});

  final List<Map<String, int>> _history = [];

  void paint(String region, int level) {
    _history.add(Map.from(state));
    state = {...state, region: level};
  }

  void undo() {
    if (_history.isEmpty) return;
    state = _history.removeLast();
  }

  void clear() {
    _history.add(Map.from(state));
    state = {};
  }
}
