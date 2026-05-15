import '../validators/number_validator.dart';
import '../validators/text_validator.dart';

class Ticket {
  int? id;
  int viewerId;
  int performanceId;
  int quantity;
  String ticketDate;

  Ticket({
    this.id,
    required this.viewerId,
    required this.performanceId,
    required this.quantity,
    required this.ticketDate,
  });

  List<String> validate() {
    final errors = <String>[];
    final viewerError = validatePositive(viewerId, 'ID зрителя');
    if (viewerError != null) errors.add(viewerError);
    final performanceError = validatePositive(performanceId, 'ID спектакля');
    if (performanceError != null) errors.add(performanceError);
    final quantityError = validatePositive(quantity, 'Количество');
    if (quantityError != null) errors.add(quantityError);
    final dateError = validateRequired(ticketDate, 'Дата билета');
    if (dateError != null) errors.add(dateError);
    return errors;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'viewerId': viewerId,
      'performanceId': performanceId,
      'quantity': quantity,
      'ticketDate': ticketDate,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      id: map['id'],
      viewerId: map['viewerId'],
      performanceId: map['performanceId'],
      quantity: map['quantity'],
      ticketDate: map['ticketDate'],
    );
  }

  @override
  String toString() {
    return '''
════════════════════════════
ID: $id
ID спектакля: $performanceId
ID зрителя: $viewerId
Количество билетов: $quantity
════════════════════════════''';
  }

  calculateTotalPrice(int i) {}
}