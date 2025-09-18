import 'package:dartz/dartz.dart';
import 'package:interview_caxita/core/error/failures.dart';
import 'package:interview_caxita/features/result/bussines/repo/api_repo.dart';
import 'package:interview_caxita/features/result/data/data_source/whole_data_source.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class ApiRepoImpl implements ApiRepo {
  final WholeDataSource apiData;
  ApiRepoImpl(this.apiData);
  @override
  Future<Either<Failure, Data>> getWholeData() async {
    try {
      final getdata = await apiData.getApiResponse();
      return right(getdata!);
    } catch (e) {
      return left(SomeSpecificError(e.toString()));
    }
  } 
}
