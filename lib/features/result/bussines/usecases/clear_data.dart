import 'package:interview_caxita/features/result/bussines/repo/locaL_dat_repo.dart';

class ClearData {
  final LocalDatRepo sqlData;
  ClearData(this.sqlData);
  Future<void> call() {
    return sqlData.clearData();
  }
}
