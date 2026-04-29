import 'package:drift/drift.dart';
import '../database/app_database.dart'; // Ajusta la ruta según tu proyecto

class CalculatorService {
  /// Calcula las calorías y macros basándose en la ecuación de Mifflin-St Jeor
  /// y un enfoque alto en proteínas para entrenamiento de fuerza/calistenia.
  static ObjetivosDiariosCompanion calcularMacros({
    required double pesoActual,
    required int alturaCm,
    required double metaPeso,
    int edad = 25, // Puedes añadir este campo a la BD luego o dejar un estándar
  }) {
    // 1. Tasa Metabólica Basal (TMB) - Ecuación para hombres
    double tmb = (10 * pesoActual) + (6.25 * alturaCm) - (5 * edad) + 5;

    // 2. Multiplicador de actividad (Ej: Calistenia intensa 3-5 veces por semana = 1.55)
    double caloriasMantenimiento = tmb * 1.55;

    // 3. Déficit calórico moderado/agresivo para bajar peso (20% de reducción)
    int caloriasMeta = (caloriasMantenimiento * 0.80).round();

    // 4. Distribución de Macros
    // Proteína alta calculada sobre el PESO META para mantener músculo (ej. 2.2g por kg)
    int proteinasG = (metaPeso * 2.2).round();
    int caloriasProteina = proteinasG * 4;

    // Grasas (25% de las calorías totales para balance hormonal)
    int grasasG = ((caloriasMeta * 0.25) / 9).round();
    int caloriasGrasa = grasasG * 9;

    // Carbohidratos (El resto de las calorías, energía para las rutinas)
    int carbohidratosG = ((caloriasMeta - caloriasProteina - caloriasGrasa) / 4)
        .round();

    return ObjetivosDiariosCompanion(
      caloriasMeta: Value(caloriasMeta),
      proteinasG: Value(proteinasG),
      carbohidratosG: Value(carbohidratosG),
      grasasG: Value(grasasG),
      fechaCalculo: Value(DateTime.now()),
    );
  }
}
