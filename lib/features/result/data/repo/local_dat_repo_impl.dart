import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/data/data_source/data_local_source.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

// class LocalDatRepoImpl implements LocalDatRepo {
//   final DataLocalSource localdazta;
//   LocalDatRepoImpl(this.localdazta);
//   @override
//   Future<void> addData(Data data) async {
//     final addingDataa = Data(
//       resultCount: data.resultCount,
//       polStatus: data.polStatus,
//       currency: data.currency,
//       suppliers: data.suppliers,
//       flightTrips: data.flightTrips,
//     );
//     log('data going  to add db');
//     localdazta.insertData(addingDataa);
//   }

//   @override
//   Future<void> clearData() async {
//     localdazta.clearData();
//   }

//   @override
// Future<Either<Failure, Data>> getData() async {
//   try {
//     final getDataaa = await localdazta.getAllData();
//     if (getDataaa == null) {
//       return left(SomeSpecificError('No data found'));
//     }
//     return right(getDataaa);
//   } catch (e) {
//     log('Error getting data: $e');
//     return left(SomeSpecificError(e.toString()));
//   }
// }}




class LocalDatRepoImpl implements LocalDatRepo {
  final DataLocalSource localdazta;
  
  LocalDatRepoImpl(this.localdazta);

  @override
  Future<void> addData(Data data) async {
    try {
      log('Data going to add to db');
      await localdazta.insertData(data);
      log('Data successfully added to db');
    } catch (e) {
      log('Error adding data to db: $e');
      rethrow;
    }
  }

  @override
  Future<void> clearData() async {
    try {
      await localdazta.clearData();
      log('Data cleared from db');
    } catch (e) {
      log('Error clearing data: $e');
      rethrow;
    }
  }

  @override
  Future<Either<Failure, Data>> getData() async {
    try {
      final getData = await localdazta.getAllData();
      
      if (getData == null) {
        log('No data found in database');
        return left(SomeSpecificError('No data found in database'));
      }
      
      log('Data retrieved successfully from database');
      return right(getData);
    } catch (e) {
      log('Error getting data from repository: $e');
      return left(SomeSpecificError(e.toString()));
    }
  }

  /// Helper method to check if local data exists
  Future<bool> hasLocalData() async {
    try {
      return await localdazta.hasData();
    } catch (e) {
      log('Error checking local data existence: $e');
      return false;
    }
  }
}