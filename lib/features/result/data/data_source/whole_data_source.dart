import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:interview_caxita/core/constants/Api_Constants/end_points.dart';
import 'package:interview_caxita/core/constants/service/network/dio_client.dart';
import 'package:interview_caxita/features/result/data/model/caxita_result_model_class.dart';

class WholeDataSource {
  final DioClient client;
  WholeDataSource(this.client);
  Future<Data?> getApiResponse() async {
    try {
      var response = await client.get(EndPoints.bigJasonResult);
      if (response is Map<String, dynamic>) {
        final apiResponseModel = CaxitMainModelClass.fromJson(response);
        final ourData = apiResponseModel.data;
        return ourData;
      } else {
        log("Unexpected response format: $response");
      }
    } on DioException catch (e) {
      log("DioException: ${e.response?.statusCode}");
      log("Error: ${e.response?.data}");
      rethrow;
    }
    return null;
  }
}
