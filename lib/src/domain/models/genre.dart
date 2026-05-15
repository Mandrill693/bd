import '../validators/text_validator.dart';

class Genre {
  int? id;
  String name;
  String description;

  Genre({this.id, required this.name, required this.description});

  List<String> validate() {
    final errors = <String>[];
    final nameError = validateRequired(name, 'Название жанра');
    if (nameError != null) errors.add(nameError);
    final descError = validateRequired(description, 'Описание');
    if (descError != null) errors.add(descError);
    return errors;
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'description': description};
  }

  factory Genre.fromMap(Map<String, dynamic> map) {
    return Genre(
      id: map['id'],
      name: map['name'],
      description: map['description'],
    );
  }

  @override
  String toString() {
    return '''
════════════════════════════
ID: $id
Жанр: $name
Описание: $description
════════════════════════════''';
  }
}