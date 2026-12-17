import '../domain/catalog_item.dart';

class CatalogState {
  const CatalogState({
    this.loading = false,
    this.failed = false,
    this.items = const [],
  });
  final bool loading, failed;
  final List<CatalogItem> items;
}
