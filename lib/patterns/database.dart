// Singleton: construction stays private; this demo holds no real connection.
class Database {
  Database._();
  static Database? _instance;
  static Database createDatabase() => _instance ??= Database._();
}
