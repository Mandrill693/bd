import 'package:test/test.dart';
import 'package:bolshoi_theatre/my_app.dart';

void main() {
  group('Тесты сущности Жанр (Genre)', () {
    test('Преобразование в Map и обратно', () {
      final genre = Genre(
        id: 1,
        name: 'Балет',
        description: 'Классические хореографические спектакли',
      );
      final map = genre.toMap();
      final restored = Genre.fromMap(map);

      expect(restored.id, genre.id);
      expect(restored.name, genre.name);
      expect(restored.description, genre.description);
    });

    test('Валидация данных жанра', () {
      final validGenre = Genre(
        name: 'Опера',
        description: 'Музыкальные вокальные спектакли',
      );
      expect(validGenre.validate(), isEmpty);

      final invalidGenre = Genre(name: '', description: '');
      expect(invalidGenre.validate(), isNotEmpty);
    });
  });

  group('Тесты сущности Спектакль (Performance)', () {
    test('Преобразование в Map и обратно', () {
      final performance = Performance(
        id: 1,
        name: 'Лебединое озеро',
        price: 3500.0,
        stock: 120,
        genreId: 1,
        directorId: 1,
      );
      final map = performance.toMap();
      final restored = Performance.fromMap(map);

      expect(restored.id, performance.id);
      expect(restored.name, performance.name);
      expect(restored.price, performance.price);
      expect(restored.stock, performance.stock);
      expect(restored.genreId, performance.genreId);
      expect(restored.directorId, performance.directorId);
    });

    test('Валидация данных спектакля', () {
      final validPerformance = Performance(
        name: 'Щелкунчик',
        price: 2800,
        stock: 200,
        genreId: 1,
      );
      expect(validPerformance.validate(), isEmpty);

      final invalidPerformance = Performance(
        name: '',
        price: 0,
        stock: -5,
        genreId: 0,
      );
      expect(invalidPerformance.validate(), isNotEmpty);
    });
  });

  group('Тесты сущности Режиссёр (Director)', () {
    test('Преобразование в Map и обратно', () {
      final director = Director(
        id: 1,
        name: 'Юрий Григорович',
        phone: '+74951234567',
        email: 'y.grigorovich@bolshoi.ru',
      );
      final map = director.toMap();
      final restored = Director.fromMap(map);

      expect(restored.id, director.id);
      expect(restored.name, director.name);
      expect(restored.phone, director.phone);
      expect(restored.email, director.email);
    });

    test('Валидация данных режиссёра', () {
      final validDirector = Director(
        name: 'Владимир Урин',
        phone: '+74957654321',
        email: 'v.urin@bolshoi.ru',
      );
      expect(validDirector.validate(), isEmpty);

      final invalidDirector = Director(
        name: '',
        phone: 'неверный_телефон',
        email: 'не_email',
      );
      expect(invalidDirector.validate(), isNotEmpty);
    });
  });

  group('Тесты сущности Зритель (Viewer)', () {
    test('Преобразование в Map и обратно', () {
      final viewer = Viewer(
        id: 1,
        name: 'Анна Иванова',
        email: 'anna.ivanova@mail.ru',
      );
      final map = viewer.toMap();
      final restored = Viewer.fromMap(map);

      expect(restored.id, viewer.id);
      expect(restored.name, viewer.name);
      expect(restored.email, viewer.email);
    });

    test('Валидация данных зрителя', () {
      final validViewer = Viewer(
        name: 'Пётр Сидоров',
        email: 'petr@example.com',
      );
      expect(validViewer.validate(), isEmpty);

      final invalidViewer = Viewer(
        name: '',
        email: 'invalid_email',
      );
      expect(invalidViewer.validate(), isNotEmpty);
    });
  });

  group('Тесты сущности Билет (Ticket)', () {
    test('Преобразование в Map и обратно', () {
      final ticket = Ticket(
        id: 1,
        viewerId: 1,
        performanceId: 1,
        quantity: 2,
        ticketDate: '2026-12-31T19:00:00',
      );
      final map = ticket.toMap();
      final restored = Ticket.fromMap(map);

      expect(restored.id, ticket.id);
      expect(restored.viewerId, ticket.viewerId);
      expect(restored.performanceId, ticket.performanceId);
      expect(restored.quantity, ticket.quantity);
      expect(restored.ticketDate, ticket.ticketDate);
    });

    test('Валидация данных билета', () {
      final validTicket = Ticket(
        viewerId: 1,
        performanceId: 1,
        quantity: 2,
        ticketDate: '2026-12-31T19:00:00',
      );
      expect(validTicket.validate(), isEmpty);

      final invalidTicket = Ticket(
        viewerId: 0,
        performanceId: 0,
        quantity: 0,
        ticketDate: '',
      );
      expect(invalidTicket.validate(), isNotEmpty);
    });
  });
}