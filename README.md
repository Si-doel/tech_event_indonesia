# tech_event_indonesia

Aplikasi Flutter dengan integrasi JSONPlaceholder, Shared Preferences, dan
strategi offline-first.

## Struktur Clean Architecture

- `lib/domain`: entity, repository contract, dan use case.
- `lib/data`: remote data source, local data source, dan repository implementation.
- `lib/presentation`: provider/state management, screens, dan widgets.

## Fitur

- GET `https://jsonplaceholder.typicode.com/posts`
- POST `https://jsonplaceholder.typicode.com/posts`
- Cache GET dengan Shared Preferences
- Indikator status koneksi real-time
- Antrean POST saat offline dan sinkronisasi saat kembali online

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
