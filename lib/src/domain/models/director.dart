import '../validators/text_validator.dart';
import '../validators/number_validator.dart';

class Director {
  int? id;
  String name;
  String phone;
  String email;

  Director({this.id, required this.name, required this.phone, required this.email});

  List<String> validate() {
    final errors = <String>[];
    final nameError = validateRequired(name, 'Название режиссёра');
    if (nameError != null) errors.add(nameError);
    final phoneError = validateRequired(phone, 'Телефон');
    if (phoneError != null) errors.add(phoneError);
    final emailError = validateRequired(email, 'Email');
    if (emailError != null) errors.add(emailError);
    return errors;
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'phone': phone, 'email': email};
  }

  factory Director.fromMap(Map<String, dynamic> map) {
    return Director(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
    );
  }
  
  get age => null;

  @override
  String toString() {
    return '''
════════════════════════════
ID: $id
Режиссёр: $name
Возраст: $age
════════════════════════════''';
  }
}