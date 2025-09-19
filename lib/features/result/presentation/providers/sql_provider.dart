import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/bussines/usecases/add_data.dart';
import 'package:interview_caxita/features/result/bussines/usecases/clear_data.dart';
import 'package:interview_caxita/features/result/bussines/usecases/getdata.dart';
import 'package:interview_caxita/features/result/data/data_source/data_local_source.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
import 'package:interview_caxita/features/result/data/repo/local_dat_repo_impl.dart';

final sqlServiceProvider = Provider<DataLocalSource>((ref) {
  return DataLocalSource();
});
final localDataRepoProvider = Provider<LocalDatRepo>((ref) {
  final localdata = ref.read(sqlServiceProvider);
  return LocalDatRepoImpl(localdata);
});
final getDatProvider = Provider<Getdata>((ref) {
  final sqlRepo = ref.read(localDataRepoProvider);
  return Getdata(sqlRepo);
});
final clearDatProvider = Provider<ClearData>((ref) {
  final sqlRepo = ref.read(localDataRepoProvider);
  return ClearData(sqlRepo);
});
final addDatProvider = Provider<AddData>((ref) {
  final sqlRepo = ref.read(localDataRepoProvider);
  return AddData(sqlRepo);
});

// class LocalStorageNotifier extends StateNotifier<Data?> {
//   LocalStorageNotifier(this._getData, this._clearData, this._addData)
//     : super(null);
//   final Getdata _getData;
//   final ClearData _clearData;
//   final AddData _addData;

//   Future<void> loadData() async {
//     final dataOrMessage = await _getData();
//     dataOrMessage.fold(
//       (l) {
//         log(l.message);
//       },
//       (data) {
//         return state = data;
//       },
//     );
//   }

//   Future<void> addData(Data data) async {
//     await _addData(data);
//   }

//   Future<void> clearData(Data data) async {
//     await _clearData();
//     state = null;
//   }
// }

final localDataNotifierProvider =
    StateNotifierProvider<LocalStorageNotifier, Data?>((ref) {
      final getdata = ref.read(getDatProvider);
      final cleardata = ref.read(clearDatProvider);
      final adddata = ref.read(addDatProvider);
      return LocalStorageNotifier(getdata, cleardata, adddata);
    });

class LocalStorageNotifier extends StateNotifier<Data?> {
  LocalStorageNotifier(this._getData, this._clearData, this._addData)
    : super(null);

  final Getdata _getData;
  final ClearData _clearData;
  final AddData _addData;

  Future<void> loadData() async {
    try {
      final dataOrMessage = await _getData();
      dataOrMessage.fold(
        (failure) {
          log('Failed to load local data: ${failure.message}');
          // Don't change state if there's an error - keep current state
        },
        (data) {
          log('Local data loaded successfully');
          state = data;
        },
      );
    } catch (e) {
      log('Error in loadData: $e');
      // Keep current state on error
    }
  }

  Future<void> addData(Data data) async {
    try {
      await _addData(data);
      state = data; // Update state after successful addition
      log('Data added to local storage and state updated');
    } catch (e) {
      log('Error adding data: $e');
      // Don't update state if there's an error
    }
  }

  Future<void> clearData() async {
    try {
      await _clearData();
      state = null;
      log('Local data cleared');
    } catch (e) {
      log('Error clearing data: $e');
      // Don't update state if clearing failed
    }
  }

  final List<String> airlineNames = [];

  List<String> getAirlineNames() {
    final data = state;
    if (data != null) {
      for (final trip in data.flightTrips) {
        for (final journey in trip.flightJourneys) {
          for (final item in journey.flightItems) {
            // Access the englishName getter to get the airline name
            airlineNames.add(item.flightInfo.englishName);
          }
        }
      }
    }

    // Use a Set to remove duplicate names if needed
    // return airlineNames.toSet().toList();

    return airlineNames.toSet().toList();
  }

  List<Map<String, dynamic>> getInitialSelectionList() {
    final uniqueAirlineNames = getAirlineNames(); // Get the unique names first
    return uniqueAirlineNames
        .map((name) => {'name': name, 'isSelected': false})
        .toList();
  }

  void toggleSelection(List<Map<String, dynamic>> list, String airlineName) {
    final index = list.indexWhere((item) => item['name'] == airlineName);
    if (index != -1) {
      // Create a new list with the updated value to trigger a UI rebuild
      list[index]['isSelected'] = !list[index]['isSelected'];
    }
  }

  // Method to check if we have any data
  bool get hasData =>
      state != null &&
      state!.flightTrips.isNotEmpty;

  // Method to get flight trips count
  int get flightTripsCount => state?.flightTrips.length ?? 0;

  @override
  void dispose() {
    super.dispose();
    getInitialSelectionList().clear();
    airlineNames.clear();
  }
}


