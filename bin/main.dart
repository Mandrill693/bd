import 'dart:convert';
import 'dart:io';

void main() async {
  stdout.encoding = utf8;

  final db = TheatreDatabase();
  await db.load();

  while (true) {
    printMenu();

    stdout.write("Выберите пункт: ");
    final choice = stdin.readLineSync(encoding: utf8);

    switch (choice) {
      case '1':
        addGenre(db);
        break;

      case '2':
        addPerformance(db);
        break;

      case '3':
        addDirector(db);
        break;

      case '4':
        addViewer(db);
        break;

      case '5':
        addTicket(db);
        break;

      case '6':
        db.showAll();
        break;

      case '0':
        await db.save();
        print("\nДанные сохранены.");
        print("Выход...");
        return;

      default:
        print("\nОшибка: неверный пункт меню");
    }
  }
}

void printMenu() {
  print(" ГОСУДАРСТВЕННЫЙ БОЛЬШОЙ ТЕАТР РОССИИ");
  print("1. Добавить жанр");
  print("2. Добавить спектакль");
  print("3. Добавить режиссёра");
  print("4. Добавить зрителя");
  print("5. Добавить билет");
  print("6. Показать всю базу данных");
  print("0. Выход");

}

class TheatreDatabase {
  List<Map<String, dynamic>> genres = [];
  List<Map<String, dynamic>> performances = [];
  List<Map<String, dynamic>> directors = [];
  List<Map<String, dynamic>> viewers = [];
  List<Map<String, dynamic>> tickets = [];

  final File file = File('bolshoi_theatre.json');

  Future<void> load() async {
    if (await file.exists()) {
      final content = await file.readAsString(encoding: utf8);

      if (content.trim().isNotEmpty) {
        final data = jsonDecode(content);

        genres = List<Map<String, dynamic>>.from(data['genres'] ?? []);
        performances =
            List<Map<String, dynamic>>.from(data['performances'] ?? []);
        directors =
            List<Map<String, dynamic>>.from(data['directors'] ?? []);
        viewers = List<Map<String, dynamic>>.from(data['viewers'] ?? []);
        tickets = List<Map<String, dynamic>>.from(data['tickets'] ?? []);
      }
    }
  }

  Future<void> save() async {
    final data = {
      'genres': genres,
      'performances': performances,
      'directors': directors,
      'viewers': viewers,
      'tickets': tickets,
    };

    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(data),
      encoding: utf8,
    );
  }

  void showAll() {
    print("\n Жанры");

    if (genres.isEmpty) {
      print("Нет данных");
    } else {
      for (var genre in genres) {
        print("ID: ${genre['id']}");
        print("Название: ${genre['name']}");
      }
    }

    print("\n спектакли");

    if (performances.isEmpty) {
      print("Нет данных");
    } else {
      for (var performance in performances) {
        print("ID: ${performance['id']}");
        print("Название: ${performance['name']}");
        print("Жанр: ${performance['genre']}");
      }
    }

    print("\n Режиссеры");

    if (directors.isEmpty) {
      print("Нет данных");
    } else {
      for (var director in directors) {
        print("ID: ${director['id']}");
        print("Имя: ${director['name']}");
      }
    }

    print("\n Зрители");

    if (viewers.isEmpty) {
      print("Нет данных");
    } else {
      for (var viewer in viewers) {
        print("ID: ${viewer['id']}");
        print("Имя: ${viewer['name']}");
      }
    }

    print("\n Билеты");

    if (tickets.isEmpty) {
      print("Нет данных");
    } else {
      for (var ticket in tickets) {
        print("ID: ${ticket['id']}");
        print("Спектакль: ${ticket['performance']}");
        print("Цена: ${ticket['price']} ₽");
      }
    }
  }
}void addGenre(TheatreDatabase db) {
  stdout.write("Введите название жанра: ");
  final name = stdin.readLineSync(encoding: utf8) ?? '';

  db.genres.add({
    'id': db.genres.length + 1,
    'name': name,
  });

  print("Жанр успешно добавлен");
}

void addPerformance(TheatreDatabase db) {
  stdout.write("Введите название спектакля: ");
  final name = stdin.readLineSync(encoding: utf8) ?? '';

  stdout.write("Введите жанр спектакля: ");
  final genre = stdin.readLineSync(encoding: utf8) ?? '';

  db.performances.add({
    'id': db.performances.length + 1,
    'name': name,
    'genre': genre,
  });

  print("Спектакль успешно добавлен");
}

void addDirector(TheatreDatabase db) {
  stdout.write("Введите имя режиссёра: ");
  final name = stdin.readLineSync(encoding: utf8) ?? '';

  db.directors.add({
    'id': db.directors.length + 1,
    'name': name,
  });

  print("Режиссёр успешно добавлен");
}

void addViewer(TheatreDatabase db) {
  stdout.write("Введите имя зрителя: ");
  final name = stdin.readLineSync(encoding: utf8) ?? '';

  db.viewers.add({
    'id': db.viewers.length + 1,
    'name': name,
  });

  print("Зритель успешно добавлен");
}

void addTicket(TheatreDatabase db) {
  stdout.write("Введите название спектакля: ");
  final performance = stdin.readLineSync(encoding: utf8) ?? '';

  stdout.write("Введите цену билета: ");
  final price = stdin.readLineSync(encoding: utf8) ?? '';

  db.tickets.add({
    'id': db.tickets.length + 1,
    'performance': performance,
    'price': price,
  });

  print("Билет успешно добавлен");
}