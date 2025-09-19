import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:interview_caxita/core/constants/service/network/dio_client.dart';
import 'package:interview_caxita/features/result/bussines/repo/api_repo.dart';
import 'package:interview_caxita/features/result/bussines/usecases/get_whole_data.dart';
import 'package:interview_caxita/features/result/data/data_source/whole_data_source.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';
import 'package:interview_caxita/features/result/data/repo/api_repo_impl.dart';
import 'package:interview_caxita/features/result/presentation/providers/sql_provider.dart';

final apiDatSourceProvider = Provider<WholeDataSource>((ref) {
  final dio = ref.read(dioClinetProvider);
  final sqlService = ref.read(sqlServiceProvider);
  return WholeDataSource(dio, sqlService);
});

final apisepoProvider = Provider<ApiRepo>((ref) {
  final apiData = ref.read(apiDatSourceProvider);
  return ApiRepoImpl(apiData);
});

final getDataProvider = Provider<GetWholeData>((ref) {
  final repo = ref.read(apisepoProvider);
  return GetWholeData(repo);
});

class ApiDataNotifier extends StateNotifier<Data?> {
  ApiDataNotifier(this.ref, this._wholeDat) : super(null);

  final GetWholeData _wholeDat;
  final Ref ref;
  Future<void> getTheData() async {
    ref.read(homePageLoadingProvider.notifier).state = true;
    try {
      final result = await _wholeDat();

      result.fold(
        (failure) {
          log("Error: ${failure.message}.>>>>>>>>>>>>>>>>>>>>>");
        },
        (data) {
          state = data;
          ref.read(localDataNotifierProvider.notifier).addData(state!);
        },
      );
    } finally {
      // Always stop loading after API call
      ref.read(homePageLoadingProvider.notifier).state = false;
    }
  }
}

final apiMessageNottifierProvider =
    StateNotifierProvider<ApiDataNotifier, Data?>((ref) {
      final getdata = ref.read(getDataProvider);
      return ApiDataNotifier(ref, getdata);
    });
final homePageLoadingProvider = StateProvider<bool>((ref) => false);
