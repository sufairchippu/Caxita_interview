import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

abstract class LocalDatRepo {
  Future<Either<Failure, Data>> getData();
  Future<void> addData(Data data);
  Future<void> clearData();
}
