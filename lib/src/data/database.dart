import 'dart:io';
import 'dart:convert';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static const String _dbPath = 'bolshoi_theatre.json';
  late Map<String, dynamic> _data;

  Future<void> init() async {
    final file = File(_dbPath);
    if (await file.exists()) {
      final content = await file.readAsString();
      _data = jsonDecode(content);
    } else {
      _data = {
        'categories': [],
        'performances': [],
        'directors': [],
        'viewers': [],
        'tickets': [],
        'nextIds': {
          'categories': 1,
          'performances': 1,
          'directors': 1,
          'viewers': 1,
          'tickets': 1,
        }
      };
      await _save();
    }
  }

  Future<void> _save() async {
    final file = File(_dbPath);
    await file.writeAsString(jsonEncode(_data));
  }

  Future<List<Map<String, dynamic>>> getAllCategories() async {
    return List<Map<String, dynamic>>.from(_data['categories']);
  }

  Future<Map<String, dynamic>?> getGenreById(int id) async {
    final categories = await getAllCategories();
    return categories.cast<Map<String, dynamic>>().firstWhere(
      (c) => c['id'] == id,
      orElse: () => {},
    );
  }

  Future<int> insertGenre(Map<String, dynamic> genre) async {
    final id = _data['nextIds']['categories'];
    genre['id'] = id;
    _data['categories'].add(genre);
    _data['nextIds']['categories'] = id + 1;
    await _save();
    return id;
  }

  Future<int> updateGenre(Map<String, dynamic> genre) async {
    final index = _data['categories'].indexWhere((c) => c['id'] == genre['id']);
    if (index != -1) {
      _data['categories'][index] = genre;
      await _save();
      return 1;
    }
    return 0;
  }

  Future<int> deleteGenre(int id) async {
    _data['categories'].removeWhere((c) => c['id'] == id);
    await _save();
    return 1;
  }

  Future<List<Map<String, dynamic>>> getAllPerformances() async {
    return List<Map<String, dynamic>>.from(_data['performances']);
  }

  Future<Map<String, dynamic>?> getPerformanceById(int id) async {
    final performances = await getAllPerformances();
    return performances.cast<Map<String, dynamic>>().firstWhere(
      (p) => p['id'] == id,
      orElse: () => {},
    );
  }

  Future<int> insertPerformance(Map<String, dynamic> performance) async {
    final id = _data['nextIds']['performances'];
    performance['id'] = id;
    _data['performances'].add(performance);
    _data['nextIds']['performances'] = id + 1;
    await _save();
    return id;
  }

  Future<int> updatePerformance(Map<String, dynamic> performance) async {
    final index = _data['performances'].indexWhere((p) => p['id'] == performance['id']);
    if (index != -1) {
      _data['performances'][index] = performance;
      await _save();
      return 1;
    }
    return 0;
  }

  Future<int> deletePerformance(int id) async {
    _data['performances'].removeWhere((p) => p['id'] == id);
    await _save();
    return 1;
  }

  Future<List<Map<String, dynamic>>> getAllDirectors() async {
    return List<Map<String, dynamic>>.from(_data['directors']);
  }

  Future<Map<String, dynamic>?> getDirectorById(int id) async {
    final directors = await getAllDirectors();
    return directors.cast<Map<String, dynamic>>().firstWhere(
      (s) => s['id'] == id,
      orElse: () => {},
    );
  }

  Future<int> insertDirector(Map<String, dynamic> director) async {
    final id = _data['nextIds']['directors'];
    director['id'] = id;
    _data['directors'].add(director);
    _data['nextIds']['directors'] = id + 1;
    await _save();
    return id;
  }

  Future<int> updateDirector(Map<String, dynamic> director) async {
    final index = _data['directors'].indexWhere((s) => s['id'] == director['id']);
    if (index != -1) {
      _data['directors'][index] = director;
      await _save();
      return 1;
    }
    return 0;
  }

  Future<int> deleteDirector(int id) async {
    _data['directors'].removeWhere((s) => s['id'] == id);
    await _save();
    return 1;
  }

  Future<List<Map<String, dynamic>>> getAllViewers() async {
    return List<Map<String, dynamic>>.from(_data['viewers']);
  }

  Future<Map<String, dynamic>?> getViewerById(int id) async {
    final viewers = await getAllViewers();
    return viewers.cast<Map<String, dynamic>>().firstWhere(
      (c) => c['id'] == id,
      orElse: () => {},
    );
  }

  Future<int> insertViewer(Map<String, dynamic> viewer) async {
    final id = _data['nextIds']['viewers'];
    viewer['id'] = id;
    _data['viewers'].add(viewer);
    _data['nextIds']['viewers'] = id + 1;
    await _save();
    return id;
  }

  Future<int> updateViewer(Map<String, dynamic> viewer) async {
    final index = _data['viewers'].indexWhere((c) => c['id'] == viewer['id']);
    if (index != -1) {
      _data['viewers'][index] = viewer;
      await _save();
      return 1;
    }
    return 0;
  }

  Future<int> deleteViewer(int id) async {
    _data['viewers'].removeWhere((c) => c['id'] == id);
    await _save();
    return 1;
  }

  Future<List<Map<String, dynamic>>> getAllTickets() async {
    return List<Map<String, dynamic>>.from(_data['tickets']);
  }

  Future<Map<String, dynamic>?> getTicketById(int id) async {
    final tickets = await getAllTickets();
    return tickets.cast<Map<String, dynamic>>().firstWhere(
      (o) => o['id'] == id,
      orElse: () => {},
    );
  }

  Future<int> insertTicket(Map<String, dynamic> ticket) async {
    final id = _data['nextIds']['tickets'];
    ticket['id'] = id;
    _data['tickets'].add(ticket);
    _data['nextIds']['tickets'] = id + 1;
    await _save();
    return id;
  }

  Future<int> updateTicket(Map<String, dynamic> ticket) async {
    final index = _data['tickets'].indexWhere((o) => o['id'] == ticket['id']);
    if (index != -1) {
      _data['tickets'][index] = ticket;
      await _save();
      return 1;
    }
    return 0;
  }

  Future<int> deleteTicket(int id) async {
    _data['tickets'].removeWhere((o) => o['id'] == id);
    await _save();
    return 1;
  }

  Future<void> close() async {
    await _save();
  }
}

Future<void> initDatabase() async {
  final db = DatabaseHelper();
  await db.init();
}