import 'catalog_item.dart';

abstract interface class CatalogRepository {
  Future<List<CatalogItem>> fetchItems();
}
