import '../validators/text_validator.dart';
import '../validators/number_validator.dart';

class Performance {
  int? id;
  String name;
  double price;
  int stock;
  int genreId;
  int? directorId;

  Performance({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.genreId,
    this.directorId,
  });

  List<String> validate() {
    final errors = <String>[];
    final nameError = validateRequired(name, 'Название спектакля');
    if (nameError != null) errors.add(nameError);
    final priceError = validatePositive(price, 'Цена');
    if (priceError != null) errors.add(priceError);
    final stockError = validatePositive(stock, 'Количество');
    if (stockError != null) errors.add(stockError);
    final catError = validatePositive(genreId, 'ID жанра');
    if (catError != null) errors.add(catError);
    return errors;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'genreId': genreId,
      'directorId': directorId,
    };
  }

  factory Performance.fromMap(Map<String, dynamic> map) {
    return Performance(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      stock: map['stock'],
      genreId: map['genreId'],
      directorId: map['directorId'],
    );
  }

  @override
  String toString() {
    return '''
════════════════════════════
ID: $id
Спектакль: $name
Цена билета: $price ₽
Количество мест: $stock
ID жанра: $genreId
ID режиссёра: $directorId
════════════════════════════''';
  }
}