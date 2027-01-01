---
name: orbit-eagle-design
description: Orbit Eagle UI design system for Flutter, with light and dark themes. Use for any work on a screen, widget, theme, colour, chart, list, form or navigation in Orbit Eagle, even if the request does not mention design.
---

# Orbit Eagle design

Style: rounded bento cards, large numbers, calm neutral surfaces, one lime accent,
floating bottom navigation. The user's reference images are inspiration only: never
copy their logos, illustrations, photos, names or exact layouts.

## Rules
1. Never hardcode a colour, radius or spacing in a widget. Read it from the theme.
2. Build and check every screen in BOTH themes. Default to the system setting and
   offer Light / Dark / System.
3. Lime is a fill, never text or thin icons on a light surface. Content on lime is
   always `onAccent`.
4. One lime hero block per screen at most.
5. Status is never colour alone: always icon + label.
6. Show only real data from the user's connections. No sample numbers, avatars or URLs.

## Colour tokens
| Token | Light | Dark | Use |
|---|---|---|---|
| background | #F2F3EF | #0C0D0B | screen |
| surface | #FFFFFF | #181A16 | cards |
| surfaceAlt | #E8EAE3 | #23261F | inputs, chips, tracks |
| textPrimary | #14150F | #F4F6EE | titles, values |
| textSecondary | #55594D | #A9AE9F | captions |
| outline | #7C8072 | #71766A | input and button borders |
| accent | #C6F135 | #C6F135 | primary action, selected |
| onAccent | #14150F | #14150F | content on accent |
| inverse | #14150F | #23261F | nav bar, feature card |
| onInverse | #F4F6EE | #F4F6EE | content on inverse |
| success | #1C7040 | #5FD38D | healthy |
| warning | #8A5A00 | #F2B84B | attention |
| danger | #B3261E | #FF8A80 | failed, down |
| info | #275EA8 | #8AB8FF | running |

Dark theme separates layers by surface colour, not shadows. Light theme may use one
soft shadow (black 6%, blur 16, y 4). Use a 1px lime edge on the selected nav item
only if it does not stand out enough.

## Shape, space, type
- Radius: card 24, hero 28, input 16, chip and button fully round.
- Spacing scale: 4, 8, 12, 16, 24, 32. Screen margin 16, card padding 16, card gap 12.
- Touch target: at least 48x48.
- Font: Manrope, bundled in app assets (never fetched at runtime), with its licence file.
- Type: hero number 44/800, screen title 28/700, card title 18/700, body 15/500,
  caption 12/600. Use tabular figures for changing numbers. Respect system text scale.

## Components
- `HeroCard`: lime, one big value, short caption, one action.
- `StatTile`: half width, icon, value, label.
- `ConnectionCard`: name, base URL host, status pill, last run.
- `EventRow`: status icon, title, source, time, at most one visible action.
- `StatusPill`: icon + word on surfaceAlt, coloured with the status token.
- `FilterChips`: horizontal scroll; selected = accent.
- `UsageBar`: label, used / limit, bar on surfaceAlt, percentage as text.
- `StepTimeline`: dots joined by a line, for run or pipeline stages.
- `AppTextField`: filled surfaceAlt, outline border, label above, error below.
- `PrimaryButton`: full width, 52 high, accent.
- `FloatingNav`: inverse pill, selected item is an accent pill with icon + label.

Bar charts: one series in textPrimary, highlighted bar in accent with its value
written above. Label axes. No 3D or decorative charts.

## Screens
### Version 1 (build these first)
1. Empty home: one sentence and an "Add connection" button.
2. Connections: list of `ConnectionCard`, add button.
3. Add connection: name, base URL, token (hidden, with show toggle), save.
4. Add request: path, method chips, run.
5. Result: status pill, response time, formatted body in a monospace scroll box.
6. Settings: theme choice.

Version 1 navigation has two items: Connections and Settings.

### Later (only when asked)
- Home: hero summary, stat tiles, failures and pinned items first.
- Inbox: filter chips and `EventRow` list.
- Usage: `UsageBar` list sorted by percent used.
- Data: sync jobs with `StepTimeline`.
Then navigation becomes Home, Inbox, Usage, Connections, Data.

## Every screen needs these states
Loading (skeleton), empty (what to do next), error (what failed and a retry),
offline (last data with its time).

## Adapting to screen size
- Under 600 wide: one column, floating bottom nav.
- 600 to 1023: navigation rail, two-column card grid.
- 1024 and up: side navigation, list and detail side by side, content max 1200.
Keep content clear of system bars and the floating nav.

## Flutter
Keep tokens in one `ThemeExtension` with `light` and `dark` instances in
`lib/theme/`, and set `ThemeData` for both. Shared widgets go in `lib/widgets/`.

## Done checklist
Both themes checked, 200% text scale does not clip, contrast holds, all four states
exist, no hardcoded colours or URLs.
