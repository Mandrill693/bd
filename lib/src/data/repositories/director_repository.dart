import '../../domain/models/director.dart';
import '../database.dart';

class DirectorRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<List<Director>> getAll() async {
    final maps = await _db.getAllDirectors();
    return maps.map((map) => Director.fromMap(map)).toList();
  }

  Future<Director?> getById(int id) async {
    final map = await _db.getDirectorById(id);
    if (map == null || map.isEmpty) return null;
    return Director.fromMap(map);
  }

  Future<int> create(Director director) async {
    return await _db.insertDirector(director.toMap());
  }

  Future<int> update(Director director) async {
    return await _db.updateDirector(director.toMap());
  }

  Future<int> delete(int id) async {
    return await _db.deleteDirector(id);
  }
}