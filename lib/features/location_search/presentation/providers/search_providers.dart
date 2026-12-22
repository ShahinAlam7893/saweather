import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:saweather/core/errors/error.dart';
import 'package:saweather/core/network/dio_client.dart';
import 'package:saweather/features/location_search/data/models/search_model.dart';

import '../../data/repositories/search_repository.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepository(ref.watch(dioProvider));
});

enum SearchStatus { idle, loading, success, error }

class SearchState {
  const SearchState({
    this.query = '',
    this.status = SearchStatus.idle,
    this.results = const [],
    this.errorMessage,
  });

  final String query;
  final SearchStatus status;
  final List<SearchResultModel> results;
  final String? errorMessage;
}

final searchProvider = NotifierProvider<SearchNotifier, SearchState>(
  SearchNotifier.new,
);

class SearchNotifier extends Notifier<SearchState> {
  static const _debounceDuration = Duration(milliseconds: 400);
  static const _minChars = 2;

  Timer? _debounce;
  CancelToken? _cancelToken;
  int _requestId = 0; 

  @override
  SearchState build() {
    ref.onDispose(() {
      _debounce?.cancel();
      _cancelToken?.cancel();
    });
    return const SearchState();
  }

  void onQueryChanged(String value) {
    _debounce?.cancel();
    _cancelToken?.cancel(); 
    _requestId++; 

    final q = value.trim();

    if (q.length < _minChars) {
      state = SearchState(query: value); 
      return;
    }

    state = SearchState(
      query: value,
      status: SearchStatus.loading,
      results: state.results,
    );

    _debounce = Timer(_debounceDuration, () => _search(q));
  }

  Future<void> _search(String q) async {
    final myId = ++_requestId;
    final token = CancelToken();
    _cancelToken = token;

    try {
      final results = await ref
          .read(searchRepositoryProvider)
          .searchLocations(q, cancelToken: token);

      if (myId != _requestId) return;

      state = SearchState(
        query: state.query,
        status: SearchStatus.success,
        results: results,
      );
    } on RequestCancelled {
      return;
    } on Failure catch (f) {
      if (myId != _requestId) return;
      state = SearchState(
        query: state.query,
        status: SearchStatus.error,
        errorMessage: f.message,
      );
    } catch (_) {
      if (myId != _requestId) return;
      state = SearchState(
        query: state.query,
        status: SearchStatus.error,
        errorMessage: 'Something went wrong.',
      );
    }
  }

  void retry() {
    final q = state.query.trim();
    if (q.length < _minChars) return;
    _debounce?.cancel();
    state = SearchState(
      query: state.query,
      status: SearchStatus.loading,
      results: state.results,
    );
    _search(q);
  }

  void clear() {
    _debounce?.cancel();
    _cancelToken?.cancel();
    _requestId++;
    state = const SearchState();
  }
}