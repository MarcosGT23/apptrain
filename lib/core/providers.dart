import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database/app_database.dart';
import 'database/daos/auth_dao.dart';

// Proveedor global de la base de datos local (Singleton)
final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

// Proveedor específico para acceder a los queries de Autenticación
final authDaoProvider = Provider<AuthDao>((ref) {
  final db = ref.watch(databaseProvider);
  return db.authDao;
});
