# Four designs, four layouts

**Why:** the four options shared one skeleton, so they felt like colour themes. Each needs its own personality so one can be chosen.

**Keep:** colours, buttons, the flip map, card stacks, dark mode, large-text support, fake data. Only `designs/` changes; `naqlplus/` stays as it is.

| | Idea | Layout | Spacing |
|---|---|---|---|
| 1 Mono Cards | A ticket in your hand | One tall ticket with a torn stub; two quiet lines below | Wide, 28 inside, 24 outside |
| 2 Soft Glass Stack | A window seat | Clear photo on top, glass rising from the bottom, map in a window shape | Airy and centred, 24 to 32 |
| 3 Map First Bento | A control board | Map takes over half; unequal tiles that follow the chosen trip | Tight, gaps of 6 |
| 4 Warm Editorial | A travel magazine | Cover photo with a cut-in title; everything hangs on one left column of 84 | Generous and uneven, full-width pictures |

**Trip pages:** 1 the whole ticket, booking on the stub. 2 one glass sheet over the photo. 3 the map with one compact block. 4 very large place names on the same column.

**Approaches considered:** changing margins only (keeps the shared skeleton, rejected); one layout with style settings (same problem); a separate layout per design (chosen).

**Done when:** tests pass at normal and large text on a small phone, and all screens are checked on the virtual phone in light and dark.
