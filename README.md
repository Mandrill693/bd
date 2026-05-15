# bolshoi_theatre — модульное CLI-приложение на Dart

Консольное приложение для управления складом интернет-магазина театра с хранением данных в JSON файле.

## Предметная область

Система автоматизации склада театра:

- жанра спектаклей (`Genre`);
- спектакли (`Performance`) с привязкой к жанра и режиссёру;
- режиссёри (`Director`);
- зрительы (`Viewer`);
- билеты (`Ticket`) с привязкой к зрительу и спектакльу.

## Архитектура и структура папок

Проект разделен на модули по слоям:

```text
lib/
  bolshoi_theatre.dart      # публичный экспорт
  src/
    domain/                   # сущности и валидаторы
      models/
        genre.dart
        performance.dart
        director.dart
        viewer.dart
        ticket.dart
      validators/
        text_validator.dart
        number_validator.dart
    data/                     # JSON хранилище и CRUD-логика
      database.dart
      repositories/
        genre_repository.dart
        performance_repository.dart
        director_repository.dart
        viewer_repository.dart
        ticket_repository.dart
    cli/                      # меню и обработка ввода
      menu.dart
      input_helper.dart
bin/
  main.dart                   # точка входа
test/
  validation_test.dart        # тесты валидации
  domain_test.dart            # тесты сущностей (toMap/fromMap)
  data_test.dart              # тесты БД (вставка/чтение)