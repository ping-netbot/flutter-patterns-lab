abstract interface class CatalogSource {
  Future<List<Map<String, String>>> load();
}
