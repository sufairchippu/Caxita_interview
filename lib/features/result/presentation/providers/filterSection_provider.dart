// A separate provider for managing the filter state
import 'package:flutter_riverpod/legacy.dart';
import 'package:interview_caxita/features/result/presentation/providers/sql_provider.dart';

final airlineFilterProvider =
    StateNotifierProvider<AirlineFilterNotifier, List<Map<String, dynamic>>>((
      ref,
    ) {
      final uniqueNames = ref
          .watch(localDataNotifierProvider.notifier)
          .getAirlineNames();
      return AirlineFilterNotifier(uniqueNames);
    });

class AirlineFilterNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  AirlineFilterNotifier(List<String> airlineNames)
    : super(
        airlineNames
            .map((name) => {'name': name, 'isSelected': false})
            .toList(),
      );

  void toggleSelection(String airlineName) {
    state = state.map((item) {
      if (item['name'] == airlineName) {
        return {...item, 'isSelected': !item['isSelected']};
      }
      return item;
    }).toList();
  }

  void clearAll() {
    state = state.map((item) => {...item, 'isSelected': false}).toList();
  }
}
