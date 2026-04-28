import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/article_model.dart';
import '../../data/models/add_article_request_model.dart';
import '../../data/repositories/article_repository.dart';

part 'article_state.dart';

class ArticleCubit extends Cubit<ArticleState> {
  final ArticleRepository articleRepository;

  ArticleCubit({required this.articleRepository}) : super(ArticleInitial());

  Future<void> fetchArticles() async {
    emit(ArticleLoading());
    try {
      final articles = await articleRepository.getArticles();
      emit(ArticlesLoaded(articles));
    } catch (e) {
      emit(ArticleFailure(e.toString()));
    }
  }

  Future<void> fetchArticleDetail(int id) async {
    emit(ArticleLoading());
    try {
      final article = await articleRepository.getArticleById(id);
      emit(ArticleDetailLoaded(article));
    } catch (e) {
      emit(ArticleFailure(e.toString()));
    }
  }

  Future<void> addArticle(AddArticleRequestModel request) async {
    emit(AddArticleLoading());
    try {
      await articleRepository.addArticle(request);
      emit(AddArticleSuccess());
    } catch (e) {
      emit(ArticleFailure("Failed to add article: ${e.toString()}"));
    }
  }
}
