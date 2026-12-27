import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/article.dart';
import '../repositories/news_repository.dart';

const categories = ['general', 'business', 'sports', 'technology', 'health'];

sealed class NewsState {
  const NewsState(this.index);
  final int index;
}

class NewsLoading extends NewsState {
  const NewsLoading(super.index);
}

class NewsLoaded extends NewsState {
  const NewsLoaded(super.index, this.articles);
  final List<Article> articles;
}

class NewsError extends NewsState {
  const NewsError(super.index);
}

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this._repository) : super(const NewsLoading(0));

  final NewsRepository _repository;
  String _lang = 'en';
  int _request = 0;

  Future<void> load({int? index, String? lang, bool refresh = false}) async {
    final i = index ?? state.index;
    _lang = lang ?? _lang;
    final request = ++_request;
    if (!refresh) emit(NewsLoading(i));
    try {
      final articles =
          await _repository.headlines(categories[i], _lang, refresh: refresh);
      // Ignore answers that arrive after the user switched tabs.
      if (request == _request) emit(NewsLoaded(i, articles));
    } catch (_) {
      if (request == _request) emit(NewsError(i));
    }
  }
}
