import 'package:test/test.dart';
import 'package:bolshoi_theatre/my_app.dart';
import 'dart:io';

void main() {
  setUpAll(() async {
    await initDatabase();
  });

  tearDownAll(() async {
    final file = File('bolshoi_theatre.json');
    if (await file.exists()) {
      await file.delete();
    }
  });

  test('Создание и чтение жанра спектакля из БД', () async {
    final db = DatabaseHelper();

    final id = await db.insertGenre({
      'name': 'Балет',
      'description': 'Классические и современные балетные постановки',
    });

    final genres = await db.getAllCategories();
    final genre = genres.firstWhere((g) => g['id'] == id);

    expect(genre['name'], 'Балет');
    expect(genre['description'], 'Классические и современные балетные постановки');
  });

  test('Создание спектакля с привязкой к жанру', () async {
    final db = DatabaseHelper();

    final genreId = await db.insertGenre({
      'name': 'Опера',
      'description': 'Вокальные музыкальные спектакли',
    });

    final performanceId = await db.insertPerformance({
      'name': 'Евгений Онегин',
      'price': 2500.0,
      'stock': 150,
      'genreId': genreId,
      'directorId': null,
    });

    final performances = await db.getAllPerformances();
    final performance =
        performances.firstWhere((p) => p['id'] == performanceId);

    expect(performance['name'], 'Евгений Онегин');
    expect(performance['genreId'], genreId);
  });

  test('Обновление информации о жанре', () async {
    final db = DatabaseHelper();

    final id = await db.insertGenre({
      'name': 'Драма',
      'description': 'Драматические спектакли',
    });

    await db.updateGenre({
      'id': id,
      'name': 'Музыкальная драма',
      'description': 'Драматические спектакли с музыкальным сопровождением',
    });

    final updated = await db.getGenreById(id);

    expect(updated!['name'], 'Музыкальная драма');
    expect(updated['description'], 'Драматические спектакли с музыкальным сопровождением');
  });

  test('Удаление жанра из репертуара', () async {
    final db = DatabaseHelper();

    final id = await db.insertGenre({
      'name': 'Мюзикл',
      'description': 'Музыкальные спектакли с танцами и вокалом',
    });

    await db.deleteGenre(id);

    final deleted = await db.getGenreById(id);

    expect(deleted, null);
  });

  test('Проверка связи Спектакль → Жанр', () async {
    final db = DatabaseHelper();

    final genreId = await db.insertGenre({
      'name': 'Балет',
      'description': 'Хореографические постановки',
    });

    final performanceId = await db.insertPerformance({
      'name': 'Лебединое озеро',
      'price': 3500.0,
      'stock': 80,
      'genreId': genreId,
      'directorId': null,
    });

    final performance = await db.getPerformanceById(performanceId);
    final genre = await db.getGenreById(performance!['genreId']);

    expect(performance['name'], 'Лебединое озеро');
    expect(genre!['name'], 'Балет');
  });
}