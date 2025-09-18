import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class Getdata {
  final LocalDatRepo sqlRepo;
  Getdata(this.sqlRepo);
  Future<Either<Failure, Data>> call() {
    return sqlRepo.getData();
  }
}
