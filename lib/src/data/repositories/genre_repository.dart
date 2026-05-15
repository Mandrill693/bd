import '../../domain/models/genre.dart';
import '../database.dart';

class GenreRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<List<Genre>> getAll() async {
    final maps = await _db.getAllCategories();
    return maps.map((map) => Genre.fromMap(map)).toList();
  }

  Future<Genre?> getById(int id) async {
    final map = await _db.getGenreById(id);
    if (map == null || map.isEmpty) return null;
    return Genre.fromMap(map);
  }

  Future<int> create(Genre genre) async {
    return await _db.insertGenre(genre.toMap());
  }

  Future<int> update(Genre genre) async {
    return await _db.updateGenre(genre.toMap());
  }

  Future<int> delete(int id) async {
    return await _db.deleteGenre(id);
  }
}