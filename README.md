# SmartCatalog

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
