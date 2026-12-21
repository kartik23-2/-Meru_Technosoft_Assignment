import 'package:contacts_manager/data/datasources/local/app_database.dart';
import 'package:drift/native.dart';

AppDatabase createTestDatabase() {
  return AppDatabase(NativeDatabase.memory());
}
