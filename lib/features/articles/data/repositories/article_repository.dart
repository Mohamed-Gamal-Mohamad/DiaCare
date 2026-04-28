import 'package:dio/dio.dart';
import '../../../../core/network/api_constants.dart';
import '../models/article_model.dart';
import '../models/add_article_request_model.dart';

class ArticleRepository {
  final Dio dio;

  ArticleRepository(this.dio);

  Future<List<ArticleModel>> getArticles() async {
    try {
      final response = await dio.get(ApiConstants.article);
      // Handle both a direct list and a nested { "data": [...] } response
      List<dynamic> data;
      if (response.data is List) {
        data = response.data as List<dynamic>;
      } else if (response.data is Map && response.data['data'] is List) {
        data = response.data['data'] as List<dynamic>;
      } else {
        data = [];
      }
      return data.map((json) => ArticleModel.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<ArticleModel> getArticleById(int id) async {
    try {
      final response = await dio.get('${ApiConstants.article}/$id');
      final json = (response.data is Map && response.data['data'] is Map)
          ? response.data['data'] as Map<String, dynamic>
          : response.data as Map<String, dynamic>;
      return ArticleModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addArticle(AddArticleRequestModel request) async {
    try {
      await dio.post(
        ApiConstants.article,
        data: request.toJson(),
      );
    } catch (e) {
      rethrow;
    }
  }
}
