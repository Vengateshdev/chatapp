import 'package:vengatchatapp/core/services/api_services.dart';
import 'package:vengatchatapp/features/cb_home/data/model/comment_model.dart';
import 'package:dio/dio.dart';

class CbServices {
  final Dio _dio = DioClient.dio;

  Future<CommentPageModel> getComments() async {
    try {
      final response = await _dio.get('comments?limit=20');

      return CommentPageModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Server Error');
    }
  }
}
