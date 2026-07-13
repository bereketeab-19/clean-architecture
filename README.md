# Flutter Clean Architecture — Number Trivia

A Number Trivia app built to demonstrate **Uncle Bob's Clean Architecture** in Flutter,
developed test-first (TDD). Enter a number (or ask for a random one) and get a piece of
trivia about it from the [Numbers API](http://numbersapi.com), with offline caching.

## What this demonstrates

- **Strict layer separation** — each feature is split into `domain` (entities, use cases,
  repository contracts), `data` (models, remote/local data sources, repository
  implementations), and `presentation` (BLoC, pages, widgets). Dependencies point inward:
  the domain layer knows nothing about Flutter, HTTP, or storage.
- **Test-driven development** — every layer was written test-first. Unit tests cover use
  cases, repositories, data sources, the input converter, and the BLoC, using `mockito`
  generated mocks and JSON fixtures.
- **Functional error handling** — failures are returned as `Either<Failure, T>` (`dartz`)
  instead of thrown exceptions, so error flows are explicit and type-checked.
- **Dependency injection** — all wiring lives in `injection_container.dart` using `get_it`,
  keeping construction out of the widget tree.
- **Offline support** — last trivia is cached with `shared_preferences` and served when
  the device is offline (`internet_connection_checker`).

## Project structure

```
lib/
├── core/                     # Shared: failures, use case base, network info, input converter
├── features/number_trivia/
│   ├── domain/               # Entities, repository contracts, use cases
│   ├── data/                 # Models, data sources (remote + local), repository impl
│   └── presentation/         # BLoC, pages, widgets
└── injection_container.dart  # get_it service locator setup
```

## Running it

```
flutter pub get
flutter run
```

## Running the tests

```
flutter test
```
