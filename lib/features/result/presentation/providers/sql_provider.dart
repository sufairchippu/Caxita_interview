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

class LocalStorageNotifier extends StateNotifier<Data?> {
  LocalStorageNotifier(this._getData, this._clearData, this._addData)
    : super(null);
  final Getdata _getData;
  final ClearData _clearData;
  final AddData _addData;

  Future<void> loadData() async {
    final dataOrMessage = await _getData();
    dataOrMessage.fold(
      (l) {
        log(l.message);
      },
      (data) {
        return state = data;
      },
    );
  }

  Future<void> addData(Data data) async {
    await _addData(data);
  }

  Future<void> clearData(Data data) async {
    await _clearData();
  }
}

final localDataNotifierProvider =
    StateNotifierProvider<LocalStorageNotifier, Data?>((ref) {
      final getdata = ref.read(getDatProvider);
      final cleardata = ref.read(clearDatProvider);
      final adddata = ref.read(addDatProvider);
      return LocalStorageNotifier(getdata, cleardata, adddata);
    });
