import '../validators/text_validator.dart';

class Viewer {
  int? id;
  String name;
  String email;

  Viewer({this.id, required this.name, required this.email});

  List<String> validate() {
    final errors = <String>[];
    final nameError = validateRequired(name, 'Имя зрителя');
    if (nameError != null) errors.add(nameError);
    final emailError = validateRequired(email, 'Email');
    if (emailError != null) errors.add(emailError);
    return errors;
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'email': email};
  }

  factory Viewer.fromMap(Map<String, dynamic> map) {
    return Viewer(
      id: map['id'],
      name: map['name'],
      email: map['email'],
    );
  }
  
  get phone => null;

  @override
  String toString() {
    return '''
════════════════════════════
ID: $id
Зритель: $name
Телефон: $phone
════════════════════════════''';
  }
}