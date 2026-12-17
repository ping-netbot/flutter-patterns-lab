import 'catalog_item.dart';
import 'catalog_repository.dart';

class LoadCatalog {
  const LoadCatalog(this.repository);
  final CatalogRepository repository;
  Future<List<CatalogItem>> call() => repository.fetchItems();
}
