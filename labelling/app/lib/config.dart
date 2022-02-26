/// Base URL of the labelling server (see labelling/server/app.py).
///
/// Override at build time without touching the source:
///   flutter run --dart-define=SERVER_URL=http://<host>:<port>/
const String baseurl = String.fromEnvironment(
  'SERVER_URL',
  defaultValue: 'http://localhost:5545/',
);
