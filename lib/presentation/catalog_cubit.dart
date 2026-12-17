import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/load_catalog.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit(this._load) : super(const CatalogState());
  final LoadCatalog _load;
  Future<void> fetch() async {
    if (state.loading) return;
    emit(const CatalogState(loading: true));
    try {
      final result = await _load();
      if (!isClosed) emit(CatalogState(items: List.unmodifiable(result)));
    } catch (_) {
      if (!isClosed) emit(const CatalogState(failed: true));
    }
  }
}
