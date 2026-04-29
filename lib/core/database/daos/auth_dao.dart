import 'package:drift/drift.dart';
import '../app_database.dart';

part 'auth_dao.g.dart';

@DriftAccessor(tables: [Usuarios, ObjetivosDiarios])
class AuthDao extends DatabaseAccessor<AppDatabase> with _$AuthDaoMixin {
  AuthDao(AppDatabase db) : super(db);

  // --- Registro y Login ---

  Future<int> registrarUsuario(UsuariosCompanion usuario) {
    return into(usuarios).insert(usuario);
  }

  Future<Usuario?> login(String carnetHash, String codigoAcceso) {
    return (select(usuarios)..where(
          (u) =>
              u.carnetHash.equals(carnetHash) &
              u.codigoAcceso.equals(codigoAcceso),
        ))
        .getSingleOrNull();
  }

  // --- Manejo de Objetivos Físicos ---

  Future<int> guardarObjetivos(ObjetivosDiariosCompanion objetivos) {
    return into(objetivosDiarios).insert(objetivos);
  }

  /// Obtiene los objetivos más recientes calculados para el dashboard
  Future<ObjetivosDiario?> obtenerUltimoObjetivo() {
    return (select(objetivosDiarios)
          ..orderBy([
            (o) => OrderingTerm(
              expression: o.fechaCalculo,
              mode: OrderingMode.desc,
            ),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Actualiza el peso en la base de datos para ver la progresión
  Future<bool> actualizarPesoActual(int idUsuario, double nuevoPeso) {
    return update(usuarios).replace(
      UsuariosCompanion(id: Value(idUsuario), pesoActual: Value(nuevoPeso)),
    );
  }
}
