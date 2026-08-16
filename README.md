# Nouba

**Stop running your business from WhatsApp.**

Nouba (Moroccan Arabic for *your turn*) is a Flutter Android booking app for salons, hammams, and clinics. This repository is a portfolio prototype for **Maison Noor**, a women’s salon in Maarif, Casablanca — no backend, mock data, local persistence.

[MIT License](LICENSE)

---

## The problem

Independent salons in Casablanca still run the book in WhatsApp groups. A client sends a voice note. Someone screenshots a paper diary. “Is 16h still ok?” arrives at 15:47. A no-show is discovered when the chair sits empty. There is no public page, no hold, no reminder that isn’t another message to remember to send.

## The solution

Two faces, one product:

1. **Public booking** — a client takes a chair at Maison Noor: service, next seven days, Casablanca wall-clock slots, name + 06/07 phone, 50 MAD hold, WhatsApp reminder copy.
2. **Owner dashboard** — Fatima Berrada opens Today (Ahlan, the book, MAD on the book, no-show risk), a week calendar, a services menu that looks editable, and settings for the French/Darija reminder template.

English UI, light French and Darija in the right places (*rendez-vous*, *Ahlan*, neighborhood names). Money is **MAD**, never USD.

## Screens

| Flow | What you see |
| --- | --- |
| Welcome | Full-bleed salon hero, ken-burns, overlapping paper sheet, wordmark, both CTAs |
| Book | Maison Noor header, five photographed services in Moroccan arches, 10:00–20:00 slots, hold + confirmation |
| Login | *Ahlan, Fatima.* Demo as `fatima@maisonnoor.ma` (any password) |
| Today | Stats, cinematic next-up, today’s chairs with Confirmed / Arrived / No-show |
| Calendar | Week strip, day agenda |
| Services | Image-led menu, mock editor |
| Settings | Business name, WhatsApp toggle, `Salam, rappel de votre rendez-vous demain à {time} chez Maison Noor.` |

Bottom navigation on the owner side: **Today · Calendar · Services · Settings**, plus a terracotta button that opens the public booking flow.

## Design

Warm Mediterranean, not default Flutter blue.

- Cream `#F6F0E6` · Ink `#1A1714` · Terracotta `#C45C26` · Olive `#3D4A3C` · Clay `#EDE4D4` · Gold `#C4A574`
- **Fraunces** for headlines, **Outfit** for UI (`google_fonts`)
- Lucide icons (not a Material-icon dump)
- Arched photography, paper grain, zellige overlay
- Staggered lists, shared-element heroes, gold dust on confirm

Salon hours are **10:00–20:00 Africa/Casablanca wall time**. Slots are constructed in that timezone so they never slip into a 17:00–02:00 UTC artifact.

## Stack

- Flutter 3 (Android + web for preview)
- `shared_preferences` — bookings, statuses, settings
- `timezone` + `intl` — Casablanca clock
- `flutter_animate`, `lucide_icons_flutter`, `google_fonts`
- Package name: `ma.nouba.app`

This is a **prototype**. There is no API. Seeded chairs (Amina El Fassi, Leila Tazi, Sara, Nadia Chraibi, …) make Today feel inhabited. New bookings persist on-device.

## How to run

```bash
flutter pub get
flutter run
```

Android device or emulator is the intended surface. Web works as a phone-framed preview:

```bash
flutter run -d chrome
# or
flutter build web
```

`flutter analyze` should be clean.

An APK needs the Android SDK / toolchain. If `flutter doctor` reports a missing Android SDK, skip `flutter build apk` — the project is still Android-ready (`applicationId` `ma.nouba.app`, cream splash, edge-to-edge).

## Demo

- Client: **Book as a client** → Maison Noor
- Owner: **Open owner dashboard** → `fatima@maisonnoor.ma` / any password
