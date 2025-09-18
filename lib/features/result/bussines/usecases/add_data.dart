import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class AddData {
  final LocalDatRepo sqlRepo;
  AddData(this.sqlRepo);
  Future<void> call(Data data) {
    return sqlRepo.addData(data);
  }
}
