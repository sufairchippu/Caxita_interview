import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';
import 'package:interview_caxita/features/result/data/data_source/data_local_source.dart';

class ClearData {
  final LocalDatRepo sqlData;
  ClearData(this.sqlData);
  Future<void> call() {
    return sqlData.clearData();
  }
}
