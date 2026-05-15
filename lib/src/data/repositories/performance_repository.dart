import '../../domain/models/performance.dart';
import '../database.dart';

class PerformanceRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<List<Performance>> getAll() async {
    final maps = await _db.getAllPerformances();
    return maps.map((map) => Performance.fromMap(map)).toList();
  }

  Future<Performance?> getById(int id) async {
    final map = await _db.getPerformanceById(id);
    if (map == null || map.isEmpty) return null;
    return Performance.fromMap(map);
  }

  Future<int> create(Performance performance) async {
    return await _db.insertPerformance(performance.toMap());
  }

  Future<int> update(Performance performance) async {
    return await _db.updatePerformance(performance.toMap());
  }

  Future<int> delete(int id) async {
    return await _db.deletePerformance(id);
  }

  Future<List<Map<String, dynamic>>> getAllWithRelations() async {
    final performances = await getAll();
    final categories = await _db.getAllCategories();
    final directors = await _db.getAllDirectors();
    
    return performances.map((p) {
      final genre = categories.firstWhere(
        (c) => c['id'] == p.genreId,
        orElse: () => {},
      );
      final director = directors.firstWhere(
        (s) => s['id'] == p.directorId,
        orElse: () => {},
      );
      return {
        'id': p.id,
        'name': p.name,
        'price': p.price,
        'stock': p.stock,
        'genreId': p.genreId,
        'directorId': p.directorId,
        'genreName': genre['name'] ?? 'Нет',
        'directorName': director['name'] ?? 'Нет',
      };
    }).toList();
  }
}