# NaqlPlus, Soft Glass Stack

The full app on demo data, for the web and Android. Log in with `amina` / `demo1234`, or the demo button.

    flutter run              # Android
    flutter run -d chrome    # website
    flutter test
    flutter gen-l10n         # after changing a text in lib/core/l10n/

| Folder | What it holds |
|---|---|
| `lib/features/` | One folder per part of the app |
| `lib/core/` | Theme, languages, routes and shared widgets |
| `lib/data/models/` | Trips, rides, bookings, money |
| `lib/data/repositories/` | What the screens can ask for |
| `lib/data/fake/` | Demo answers, to be replaced by the backend |
| `lib/data/providers/` | What the screens watch. `sources.dart` is the only file to change for the backend |
