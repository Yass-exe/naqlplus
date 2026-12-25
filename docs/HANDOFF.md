# NaqlPlus: where we are

Last updated: 2026-12-24. Read this first in a new session.

## The project

A mobile app connecting passengers in Algeria with approved transport operators. Two services: **daily commuter trips** and **group trips on request**. Three roles: passenger, operator, admin.

- Bachelor's thesis demo first, meant to be proposed for government use. 4 to 6 months available.
- Thesis document: `~/Documents/NaqlPlus_Memoire.docx`
- Requirements note: `~/obsidian/studies/naqlplus requirments.md`

## Next step

**The Soft Glass design (design 2) now has the full passenger journey, on fake data.** Try it, then confirm it as the final design. Until then nothing is final.

Built: everything in `docs/PLAN.md`. Accounts, bus search and booking, rides (now or reserved, live map, chat, share, safety, rating, receipt), wallet and promo codes, saved places, notifications, group trips with offers, driver mode, help, edit profile, and a wide layout for the website.
Not built: operator and admin screens, backend, real GPS, real payments.

A note with a UML diagram for each functionality: `~/obsidian/AI/naqlplus.md`.

- Platforms: **web and Android only**, decided on 2026-12-24. The iOS and Linux folders were removed. `flutter create --platforms=ios .` brings one back.
- Vehicles: **buses and our own vans only**, decided on 2026-12-25. No taxis or cars. A van takes 15 people and is Regular or Comfort.
- **Three ways to travel**, chosen on the search page: community bus, NaqlPlus regular van (about 1.3 times the bus price), NaqlPlus comfort van (about 1.6 times). Prices are per seat, set in `_seatPrice` in `fake_trip_repository.dart`. Ride now hires a whole van.
- This branch is a design test. The user will move the parts they like to the final branch.
- `lib/data/providers/sources.dart` is the only file to change when the backend exists.
- `lib/data/fake/demo_pace.dart` sets how fast the demo rides, offers and approvals go.
- A ride paid with the wallet is charged when requested, and refunded when canceled.
- Places and roads between Algiers and Boumerdès are approximate, in `lib/data/fake/city_map.dart`.
- The French and Arabic texts were written by Claude. Have a fluent speaker read them before the defense.
- Texts live in `lib/core/l10n/app_en.arb`, `app_fr.arb` and `app_ar.arb`. A new text goes in all three.
- A favorite bus is one route, operator and time. Its page shows the next departure.

- Demo account: username `amina`, password `demo1234`, or the demo button.
- Accounts and bookings are lost when the app closes. That is normal until the backend exists.
- The work belongs on the branch `design-2-soft-glass`.

Once chosen:
1. Move that design into `naqlplus/`, the main app. Set its app ID back to `dz.naqlplus.app` and its name back to `NaqlPlus`.
2. Delete `designs/`, after confirming.
3. Merge into `main`.
4. Start Stage 1.

## Decisions made

- **Frontend first**, on fake data. Backend later: Java, Spring Boot and PostgreSQL. The frontend and Flutter are confirmed; the backend stack was proposed and not objected to.
- **No Supabase.** Personal data should stay in Algeria. No source was found confirming that Algeria blocks it, so don't claim that in the thesis.
- **Claude writes the code and explains it**, so it can be defended in front of the jury.
- Material 3. The colours and button styles of all four designs are liked and should stay.
- Buses are paid in cash. The wallet and card are a demo, with no real money. No live GPS or seat selection.

Proposed rules, not confirmed one by one:
- Free cancellation until 2 hours before a daily trip, 48 hours before a group trip
- Daily requests grouped by same pickup, same destination, same 30-minute window
- Operators can't publish before admin approval
- Passengers book a place, not a seat number

## The four designs

Each is on its own branch, and they are compared in `designs/README.md`. Only design 2 has every functionality.

`naqlplus/` still holds the first version of the Warm Editorial design.

## Stages

- [x] 0. Foundation and style sample (waiting for the design choice)
- [ ] 1. Accounts: welcome, register, log in, profile, three roles
- [ ] 2. Passenger, daily trips: search, booking, my bookings, cancel
- [ ] 3. Passenger, group trips, daily requests, monthly subscription
- [ ] 4. Operator: vehicles, trips, bookings, demand, offers
- [ ] 5. Admin and in-app notifications
- [ ] 6. Polish: empty and error screens, Arabic right-to-left, French, thesis screenshots
- [ ] Later: backend, as a separate plan

Full plan: `~/.claude/plans/cozy-zooming-dahl-of-8f2688a0-4e71-4420-badb-cd32cf44ebf6.md`

## Git

_Updated 2026-12-23: the branches are now `main` and one per design (`design-1-mono-cards`, `design-2-soft-glass`, `design-3-map-first`, `design-4-warm-editorial`), all on GitHub. The table below is the older layout._

| Branch | Contains |
|---|---|
| `main` | README only. The only branch on GitHub |
| `stage-0-foundation` | First version of the app and the theme switch |
| `design-options` | All of that plus the four designs. **Current branch** |

- The GitHub repository `Yass-exe/naqlplus` is **public**, although private was the original wish. To change it:
  `gh repo edit Yass-exe/naqlplus --visibility private --accept-visibility-change-consequences`

## Run and check

```bash
# Start the virtual phone
flutter emulators --launch Medium_Phone_API_37.0

# Run a design
cd ~/naqlplus/designs/"design 2 (Soft Glass Stack)"
flutter run              # Android
flutter run -d chrome    # website

# Check it
flutter analyze
flutter test
```

Last check on 2026-12-24: all 50 tests passed. The website was walked through in Chromium at desktop and phone size, and a ride was taken on the virtual phone. Nothing has been tried on a real phone.

## How the code is organised

- `lib/core/theme/app_theme.dart`: colours and text sizes
- `lib/data/repositories/`: what the screens can ask for. The backend will answer the same questions later
- `lib/data/fake/`: demo data. Operators and prices are invented
- `lib/features/`: one folder per part of the app
- `lib/core/l10n/app_en.arb`: all text. Run `flutter gen-l10n` after changing it

## Technical notes

- Import `package:material_ui/material_ui.dart`, never `flutter/material.dart`, which is deprecated in this Flutter version (3.50.4).
- Android can report a screen height of zero on the first frame. Never let a size or padding go negative. Each design has a test for this.
- Every map must show "© OpenStreetMap contributors". The public map server is fine for a light demo; a real launch needs its own.
- Every photo needs its visible credit (CC BY-SA 4.0). See `docs/credits.md`.
- Test at 320 x 640 with 1.6x text. The tests already do.
- PostgreSQL is not installed yet. It's only needed for the backend.

## Before real users

ANPDP authorization for personal data, hosting in Algeria, a security audit, backups, and the government body's own requirements. No government body is confirmed as involved yet.
