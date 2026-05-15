import 'dart:io';
import 'input_helper.dart';
import '../data/repositories/genre_repository.dart';
import '../data/repositories/performance_repository.dart';
import '../data/repositories/director_repository.dart';
import '../data/repositories/viewer_repository.dart';
import '../data/repositories/ticket_repository.dart';
import '../domain/models/genre.dart';
import '../domain/models/performance.dart';
import '../domain/models/director.dart';
import '../domain/models/viewer.dart';
import '../domain/models/ticket.dart';

class Menu {
  final GenreRepository _genreRepo = GenreRepository();
  final PerformanceRepository _performanceRepo = PerformanceRepository();
  final DirectorRepository _directorRepo = DirectorRepository();
  final ViewerRepository _viewerRepo = ViewerRepository();
  final TicketRepository _ticketRepo = TicketRepository();

  Future<void> run() async {
    while (true) {
      print('1. Управление жанрами');
      print('2. Управление спектаклями');
      print('3. Управление режиссёрами');
      print('4. Управление зрителями');
      print('5. Управление билетами');
      print('6. Показать всю базу данных');
      print('0. Выход');

      final choice = InputHelper.askInt('Выберите пункт', positive: false);
      
      switch (choice) {
        case 1:
          await _genreMenu();
          break;
        case 2:
          await _performanceMenu();
          break;
        case 3:
          await _directorMenu();
          break;
        case 4:
          await _viewerMenu();
          break;
        case 5:
          await _ticketMenu();
          break;
        case 6:
          await _showAll();
          break;
        case 0:
          print('До свидания!');
          return;
        default:
          print('Неверный выбор');
      }
    }
  }

  Future<void> _genreMenu() async {
    while (true) {
      print('Жанры');
      print('1. Список жанров');
      print('2. Добавить жанр');
      print('3. Редактировать жанр');
      print('4. Удалить жанр');
      print('0. Назад');
      
      final choice = InputHelper.askInt('Выбор', positive: false);
      
      switch (choice) {
        case 1:
          final categories = await _genreRepo.getAll();
          if (categories.isEmpty) {
            print('Жанры не найдены');
          } else {
            for (var c in categories) print(c);
          }
          break;
        case 2:
          final name = InputHelper.askString('Название жанра');
          final desc = InputHelper.askString('Описание');
          final genre = Genre(name: name, description: desc);
          final errors = genre.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            final id = await _genreRepo.create(genre);
            print('Жанр добавлена с ID: $id');
          }
          break;
        case 3:
          final id = InputHelper.askInt('ID жанра для редактирования');
          final existing = await _genreRepo.getById(id);
          if (existing == null) {
            print('Жанр не найдена');
            break;
          }
          final name = InputHelper.askString('Новое название (${existing.name})');
          final desc = InputHelper.askString('Новое описание (${existing.description})');
          final updated = Genre(id: id, name: name, description: desc);
          final errors = updated.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            await _genreRepo.update(updated);
            print('Жанр обновлена');
          }
          break;
        case 4:
          final id = InputHelper.askInt('ID жанра для удаления');
          await _genreRepo.delete(id);
          print('Жанр удалена');
          break;
        case 0:
          return;
      }
    }
  }

  Future<void> _performanceMenu() async {
    while (true) {
      print('Спектакли');
      print('1. Список спектаклей');
      print('2. Добавить спектакль');
      print('3. Редактировать спектакль');
      print('4. Удалить спектакль');
      print('0. Назад');
      
      final choice = InputHelper.askInt('Выбор', positive: false);
      
      switch (choice) {
        case 1:
          final performances = await _performanceRepo.getAll();
          if (performances.isEmpty) {
            print('Спектакли не найдены');
          } else {
            for (var p in performances) print(p);
          }
          break;
        case 2:
          final name = InputHelper.askString('Название спектакля');
          final price = InputHelper.askDouble('Цена');
          final stock = InputHelper.askInt('Количество');
          final genreId = InputHelper.askInt('ID жанра');
          final directorId = InputHelper.askIntOptional('ID режиссёра');
          final performance = Performance(
            name: name,
            price: price,
            stock: stock,
            genreId: genreId,
            directorId: directorId,
          );
          final errors = performance.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            final id = await _performanceRepo.create(performance);
            print('Спектакль добавлен с ID: $id');
          }
          break;
        case 3:
          final id = InputHelper.askInt('ID спектакля для редактирования');
          final existing = await _performanceRepo.getById(id);
          if (existing == null) {
            print('Спектакль не найден');
            break;
          }
          final name = InputHelper.askString('Новое название (${existing.name})');
          final price = InputHelper.askDouble('Новая цена (${existing.price})');
          final stock = InputHelper.askInt('Новое количество (${existing.stock})');
          final genreId = InputHelper.askInt('Новый ID жанра (${existing.genreId})');
          final directorId = InputHelper.askIntOptional('Новый ID режиссёра');
          final updated = Performance(
            id: id,
            name: name,
            price: price,
            stock: stock,
            genreId: genreId,
            directorId: directorId,
          );
          final errors = updated.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            await _performanceRepo.update(updated);
            print('Спектакль обновлён');
          }
          break;
        case 4:
          final id = InputHelper.askInt('ID спектакля для удаления');
          await _performanceRepo.delete(id);
          print('Спектакль удалён');
          break;
        case 0:
          return;
      }
    }
  }

  Future<void> _directorMenu() async {
    while (true) {
      print('Режиссёри');
      print('1. Список режиссёров');
      print('2. Добавить режиссёра');
      print('3. Редактировать режиссёра');
      print('4. Удалить режиссёра');
      print('0. Назад');
      
      final choice = InputHelper.askInt('Выбор', positive: false);
      
      switch (choice) {
        case 1:
          final directors = await _directorRepo.getAll();
          if (directors.isEmpty) {
            print('Режиссёри не найдены');
          } else {
            for (var s in directors) print(s);
          }
          break;
        case 2:
          final name = InputHelper.askString('Название режиссёра');
          final phone = InputHelper.askString('Телефон');
          final email = InputHelper.askString('Email');
          final director = Director(name: name, phone: phone, email: email);
          final errors = director.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            final id = await _directorRepo.create(director);
            print('Режиссёр добавлен с ID: $id');
          }
          break;
        case 3:
          final id = InputHelper.askInt('ID режиссёра для редактирования');
          final existing = await _directorRepo.getById(id);
          if (existing == null) {
            print('Режиссёр не найден');
            break;
          }
          final name = InputHelper.askString('Новое название (${existing.name})');
          final phone = InputHelper.askString('Новый телефон (${existing.phone})');
          final email = InputHelper.askString('Новый email (${existing.email})');
          final updated = Director(id: id, name: name, phone: phone, email: email);
          final errors = updated.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            await _directorRepo.update(updated);
            print('Режиссёр обновлён');
          }
          break;
        case 4:
          final id = InputHelper.askInt('ID режиссёра для удаления');
          await _directorRepo.delete(id);
          print('Режиссёр удалён');
          break;
        case 0:
          return;
      }
    }
  }

  Future<void> _viewerMenu() async {
    while (true) {
      print('Зрители');
      print('1. Список зрителей');
      print('2. Добавить зрителя');
      print('3. Редактировать зрителя');
      print('4. Удалить зрителя');
      print('0. Назад');
      
      final choice = InputHelper.askInt('Выбор', positive: false);
      
      switch (choice) {
        case 1:
          final viewers = await _viewerRepo.getAll();
          if (viewers.isEmpty) {
            print('Зрители не найдены');
          } else {
            for (var c in viewers) print(c);
          }
          break;
        case 2:
          final name = InputHelper.askString('Имя зрителя');
          final email = InputHelper.askString('Email');
          final viewer = Viewer(name: name, email: email);
          final errors = viewer.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            final id = await _viewerRepo.create(viewer);
            print('Зритель добавлен с ID: $id');
          }
          break;
        case 3:
          final id = InputHelper.askInt('ID зрителя для редактирования');
          final existing = await _viewerRepo.getById(id);
          if (existing == null) {
            print('Зритель не найден');
            break;
          }
          final name = InputHelper.askString('Новое имя (${existing.name})');
          final email = InputHelper.askString('Новый email (${existing.email})');
          final updated = Viewer(id: id, name: name, email: email);
          final errors = updated.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            await _viewerRepo.update(updated);
            print('Зритель обновлён');
          }
          break;
        case 4:
          final id = InputHelper.askInt('ID зрителя для удаления');
          await _viewerRepo.delete(id);
          print('Зритель удалён');
          break;
        case 0:
          return;
      }
    }
  }

  Future<void> _ticketMenu() async {
    while (true) {
      print('Билеты');
      print('1. Список билетов');
      print('2. Добавить билет');
      print('3. Редактировать билет');
      print('4. Удалить билет');
      print('0. Назад');
      
      final choice = InputHelper.askInt('Выбор', positive: false);
      
      switch (choice) {
        case 1:
          final tickets = await _ticketRepo.getAllWithDetails();
          if (tickets.isEmpty) {
            print('Билеты не найдены');
          } else {
            for (var o in tickets) {
              print('Билет #${o['id']} | Зритель: ${o['viewerName']} | '
                    'Спектакль: ${o['performanceName']} | Кол-во: ${o['quantity']} | Дата: ${o['ticketDate']}');
            }
          }
          break;
        case 2:
          final viewers = await _viewerRepo.getAll();
          print('Доступные зрительы:');
          for (var c in viewers) print(c);
          
          final performances = await _performanceRepo.getAll();
          print('Доступные спектакли:');
          for (var p in performances) print(p);
          
          final viewerId = InputHelper.askInt('ID зрителя');
          final performanceId = InputHelper.askInt('ID спектакля');
          final quantity = InputHelper.askInt('Количество');
          final ticketDate = DateTime.now().toIso8601String();
          
          final ticket = Ticket(
            viewerId: viewerId,
            performanceId: performanceId,
            quantity: quantity,
            ticketDate: ticketDate,
          );
          final errors = ticket.validate();
          if (errors.isNotEmpty) {
            print('Ошибки: ${errors.join(', ')}');
          } else {
            final id = await _ticketRepo.create(ticket);
            print('Билет создан с ID: $id');
          }
          break;
        case 3:
          final id = InputHelper.askInt('ID билета для редактирования');
          final existing = await _ticketRepo.getById(id);
          if (existing == null) {
            print('Билет не найден');
            break;
          }
          final quantity = InputHelper.askInt('Новое количество (${existing.quantity})');
          final updated = Ticket(
            id: id,
            viewerId: existing.viewerId,
            performanceId: existing.performanceId,
            quantity: quantity,
            ticketDate: existing.ticketDate,
          );
          await _ticketRepo.update(updated);
          print('Билет обновлён');
          break;
        case 4:
          final id = InputHelper.askInt('ID билета для удаления');
          await _ticketRepo.delete(id);
          print('Билет удалён');
          break;
        case 0:
          return;
      }
    }
  }

  Future<void> _showAll() async {
    print('Все данные бд');
    
    print('Жанры');
    final categories = await _genreRepo.getAll();
    for (var c in categories) print(c);
    
    print('Режиссёри');
    final directors = await _directorRepo.getAll();
    for (var s in directors) print(s);
    
    print('спектакли');
    final performances = await _performanceRepo.getAllWithRelations();
    for (var p in performances) {
      print('ID: ${p['id']} | ${p['name']} | Цена: ${p['price']}₽ | '
            'В наличии: ${p['stock']} | Жанр: ${p['genreName'] ?? "Нет"} | '
            'Режиссёр: ${p['directorName'] ?? "Нет"}');
    }
    
    print('Зрители');
    final viewers = await _viewerRepo.getAll();
    for (var c in viewers) print(c);
    
    print('Билеты');
    final tickets = await _ticketRepo.getAllWithDetails();
    for (var o in tickets) {
      print('Билет #${o['id']} | Зритель: ${o['viewerName']} | '
            'Спектакль: ${o['performanceName']} | Кол-во: ${o['quantity']} | Дата: ${o['ticketDate']}');
    }
  }
}