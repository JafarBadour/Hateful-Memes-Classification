# Labelling app

Flutter client (Android + web) that volunteers used to label memes. Memes
arrive as a swipeable card stack: **swipe left = hateful**, **swipe right =
benign**, **skip = not a meme**. A pie chart shows the volunteer their own
hateful/benign split next to the global one.

Walkthrough with screenshots: `../../docs/labelling-guidelines.pdf`.

## Running

Needs Flutter with Dart SDK `>=2.7.0 <3.0.0` (a pre-null-safety release;
`flutter downgrade` or FVM if your toolchain is newer).

```bash
flutter pub get
flutter run --dart-define=SERVER_URL=http://localhost:5545/
flutter build web --dart-define=SERVER_URL=http://localhost:5545/
```

`SERVER_URL` must end with a trailing slash — the code concatenates paths
directly onto it. Default is `http://localhost:5545/`
(`lib/config.dart`).

## Structure

| File | Role |
|---|---|
| `lib/main.dart` | routes: `/` → `/consent` → `/loading` → `/home` |
| `lib/loading_first.dart` | splash, forwards to the consent screen |
| `lib/consent.dart` | consent text and the volunteer-id field |
| `lib/loading.dart` | fetches this volunteer's meme list from `/get_links` |
| `lib/classifier.dart` | the card stack; posts to `/classify`, polls `/stats` |
| `lib/config.dart` | server base URL |

The volunteer id is a free-text login that exists only to preserve progress —
re-entering the same id resumes where you left off.
