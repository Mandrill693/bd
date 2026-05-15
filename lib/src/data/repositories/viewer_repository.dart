import '../../domain/models/viewer.dart';
import '../database.dart';

class ViewerRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<List<Viewer>> getAll() async {
    final maps = await _db.getAllViewers();
    return maps.map((map) => Viewer.fromMap(map)).toList();
  }

  Future<Viewer?> getById(int id) async {
    final map = await _db.getViewerById(id);
    if (map == null || map.isEmpty) return null;
    return Viewer.fromMap(map);
  }

  Future<int> create(Viewer viewer) async {
    return await _db.insertViewer(viewer.toMap());
  }

  Future<int> update(Viewer viewer) async {
    return await _db.updateViewer(viewer.toMap());
  }

  Future<int> delete(int id) async {
    return await _db.deleteViewer(id);
  }
}