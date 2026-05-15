import '../../domain/models/ticket.dart';
import '../database.dart';

class TicketRepository {
  final DatabaseHelper _db = DatabaseHelper();

  Future<List<Ticket>> getAll() async {
    final maps = await _db.getAllTickets();
    return maps.map((map) => Ticket.fromMap(map)).toList();
  }

  Future<Ticket?> getById(int id) async {
    final map = await _db.getTicketById(id);
    if (map == null || map.isEmpty) return null;
    return Ticket.fromMap(map);
  }

  Future<int> create(Ticket ticket) async {
    return await _db.insertTicket(ticket.toMap());
  }

  Future<int> update(Ticket ticket) async {
    return await _db.updateTicket(ticket.toMap());
  }

  Future<int> delete(int id) async {
    return await _db.deleteTicket(id);
  }

  Future<List<Map<String, dynamic>>> getAllWithDetails() async {
    final tickets = await getAll();
    final viewers = await _db.getAllViewers();
    final performances = await _db.getAllPerformances();
    
    return tickets.map((o) {
      final viewer = viewers.firstWhere(
        (c) => c['id'] == o.viewerId,
        orElse: () => {},
      );
      final performance = performances.firstWhere(
        (p) => p['id'] == o.performanceId,
        orElse: () => {},
      );
      return {
        'id': o.id,
        'viewerId': o.viewerId,
        'performanceId': o.performanceId,
        'quantity': o.quantity,
        'ticketDate': o.ticketDate,
        'viewerName': viewer['name'] ?? 'Неизвестный',
        'performanceName': performance['name'] ?? 'Неизвестный',
      };
    }).toList();
  }
}