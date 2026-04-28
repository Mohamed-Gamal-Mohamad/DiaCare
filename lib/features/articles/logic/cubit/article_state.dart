part of 'article_cubit.dart';

abstract class ArticleState extends Equatable {
  const ArticleState();

  @override
  List<Object> get props => [];
}

class ArticleInitial extends ArticleState {}

class ArticleLoading extends ArticleState {}

class AddArticleLoading extends ArticleState {}

class AddArticleSuccess extends ArticleState {}

class ArticlesLoaded extends ArticleState {
  final List<ArticleModel> articles;

  const ArticlesLoaded(this.articles);

  @override
  List<Object> get props => [articles];
}

class ArticleDetailLoaded extends ArticleState {
  final ArticleModel article;

  const ArticleDetailLoaded(this.article);

  @override
  List<Object> get props => [article];
}

class ArticleFailure extends ArticleState {
  final String message;

  const ArticleFailure(this.message);

  @override
  List<Object> get props => [message];
}
