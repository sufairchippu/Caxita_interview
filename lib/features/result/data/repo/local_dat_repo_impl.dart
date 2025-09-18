import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/data/data_source/data_local_source.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class LocalDatRepoImpl implements LocalDatRepo {
  final DataLocalSource localdazta;
  LocalDatRepoImpl(this.localdazta);
  @override
  Future<void> addData(Data data) async {
    final addingDataa = Data(
      resultCount: data.resultCount,
      polStatus: data.polStatus,
      currency: data.currency,
      suppliers: data.suppliers,
      flightTrips: data.flightTrips,
    );
    log('data going  to add db');
    localdazta.insertData(addingDataa);
  }

  @override
  Future<void> clearData() async {
    localdazta.clearData();
  }

  @override
  Future<Either<Failure, Data>> getData() async {
    try {
      final getDataaa = await localdazta.getAllData();
      return right(getDataaa);
    } catch (e) {
      return left(SomeSpecificError(e.toString()));
    }
  }
}
