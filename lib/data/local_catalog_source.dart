import 'catalog_source.dart';

class LocalCatalogSource implements CatalogSource {
  const LocalCatalogSource();
  @override
  Future<List<Map<String, String>>> load() async => const [
    {
      'name': 'Networking checklist',
      'category': 'Network lab',
      'detail': 'Check addressing, routes and DNS in that order.',
    },
    {
      'name': 'SQL constraint checklist',
      'category': 'Database lab',
      'detail': 'Verify valid records and compare SQLSTATEs for rejected rows.',
    },
    {
      'name': 'Mobile release notes',
      'category': 'Flutter lab',
      'detail': 'Record what changed and what ran before distributing a build.',
    },
  ];
}
