import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/bussines/repo/api_repo.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class GetWholeData {
  final ApiRepo _apiRepo;
  GetWholeData(this._apiRepo);
  Future<Either<Failure, Data>> call() {
    return _apiRepo.getWholeData();
  }
}
