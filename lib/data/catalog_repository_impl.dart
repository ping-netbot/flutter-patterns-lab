import '../domain/catalog_item.dart';
import '../domain/catalog_repository.dart';
import 'catalog_source.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl(this.source);
  final CatalogSource source;
  @override
  Future<List<CatalogItem>> fetchItems() async => [
    for (final row in await source.load())
      CatalogItem(row['name']!, row['category']!, row['detail']!),
  ];
}
