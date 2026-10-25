
import 'package:dr_plant/core/services/disease_cache_service.dart';
import 'package:dr_plant/features/diseases/cubit/disease_states.dart';
import 'package:dr_plant/features/diseases/data/services/disease_data_source.dart';
import 'package:dr_plant/features/home/data/model/disease_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiseaseCubit extends Cubit<DiseaseState> {
  final DiseaseDataSource dataSource;
  final DiseaseCacheService cacheService;

  DiseaseCubit(
    this.dataSource, {
    DiseaseCacheService? cacheService,
  })  : cacheService = cacheService ?? DiseaseCacheService(),
        super(DiseaseInitial());

  final List<DiseaseModel> _diseases = [];

  int _currentPage = 1;
  int _lastPage = 1;
  int _total = 0;
  String _query = '';
  bool _isLoadingMore = false;

  Future<void> getDiseases({String query = ''}) async {
    _query = query.trim();
    _currentPage = 1;
    _lastPage = 1;
    _total = 0;
    _diseases.clear();

    final cacheKey = _cacheKey(1, _query);
    final cachedPage = cacheService.getDiseases(cacheKey);

    if (cachedPage != null) {
      _diseases.addAll(cachedPage.diseases);
      _currentPage = cachedPage.currentPage;
      _lastPage = cachedPage.lastPage;
      _total = cachedPage.total;
      _emitSuccess();
    } else {
      emit(DiseaseLoading());
    }

    try {
      final result = await dataSource.getDiseases(
        page: 1,
        query: _query,
      );

      await cacheService.saveDiseases(
        _cacheKey(1, _query),
        result,
      );

      _diseases
        ..clear()
        ..addAll(result.diseases);

      _currentPage = result.currentPage;
      _lastPage = result.lastPage;
      _total = result.total;

      _emitSuccess();
    } catch (error) {
      if (_diseases.isEmpty) {
        emit(DiseaseError(_getErrorMessage(error)));
      }
    }
  }

  Future<void> loadNextPage() async {
    if (_isLoadingMore ||
        _currentPage >= _lastPage ||
        state is! DiseaseSuccess) {
      return;
    }

    _isLoadingMore = true;
    final nextPage = _currentPage + 1;

    try {
      final result = await dataSource.getDiseases(
        page: nextPage,
        query: _query,
      );

      await cacheService.saveDiseases(
        _cacheKey(nextPage, _query),
        result,
      );

      _diseases.addAll(result.diseases);
      _currentPage = result.currentPage;
      _lastPage = result.lastPage;
      _total = result.total;

      _emitSuccess();
    } catch (_) {
      final cachedPage = cacheService.getDiseases(
        _cacheKey(nextPage, _query),
      );

      if (cachedPage != null) {
        _diseases.addAll(cachedPage.diseases);
        _currentPage = cachedPage.currentPage;
        _lastPage = cachedPage.lastPage;
        _total = cachedPage.total;
        _emitSuccess();
      }
    } finally {
      _isLoadingMore = false;
    }
  }

  String _cacheKey(int page, String query) {
    final normalizedQuery = query.trim().toLowerCase();
    return 'page_${page}_query_$normalizedQuery';
  }

  void _emitSuccess() {
    emit(
      DiseaseSuccess(
        diseases: List.unmodifiable(_diseases),
        currentPage: _currentPage,
        lastPage: _lastPage,
        total: _total,
      ),
    );
  }

  String _getErrorMessage(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
