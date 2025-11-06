# pretty_things

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Frontend-only / Mock API

This project uses an in-memory mock service located at `lib/services/api_service.dart`.
Registration, login, and product CRUD are simulated in-memory and do not require a backend server.

If you need to switch back to a real backend in the future, replace `ApiService` implementation
or refactor to inject a different service implementation.
