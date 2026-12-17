import 'database.dart';

class DatabaseClient {
  const DatabaseClient();
  bool sameInstance() =>
      identical(Database.createDatabase(), Database.createDatabase());
}
