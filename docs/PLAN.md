# Plan: Uber-style functionality, frontend only

Date: 2026-12-24. Branch: `design-2-soft-glass`. Everything runs on fake data behind repositories, so a backend can replace it without changing screens.

| # | Functionality | What the user can do |
|---|---|---|
| 1 | Ride now | Choose pickup, one extra stop and destination by name or on a map; compare Regular van and Comfort van prices, for the whole van; request |
| 2 | Live ride | Searching, driver on the way, arrived, riding, arrived at destination; driver, plate, PIN, bus/van moving on the map |
| 3 | Reserve | Plan a ride up to 7 days ahead, cancel it |
| 4 | Chat, share, safety | Message the driver, copy the trip details, emergency numbers |
| 5 | Rate, tip, receipt | After each ride |
| 6 | Wallet | Balance, top up, demo card, promo codes, transactions |
| 7 | Saved places | Home, work and others |
| 8 | Notifications | Inbox with unread count |
| 9 | Group trips | Request, compare offers, accept one, cancel until 48 h before |
| 10 | Driver mode | Apply, approval, go online, accept, PIN, finish, earnings |
| 11 | Help | Questions and answers, report a problem |
| 12 | Edit profile | Name and phone |
| 13 | Website | Same app in a browser, with a wide layout |

Status: all built on 2026-12-24.

Approach: one repository per subject, with live updates as streams (the backend can later send the same updates over a WebSocket). Considered and rejected: timers inside screens (state lost when leaving the page) and one big state object (hard to replace piece by piece).

Not included: real payments, real GPS, phone calls, food or parcel delivery, operator and admin screens.
