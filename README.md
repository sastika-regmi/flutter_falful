# Falful Bebashaye

**AI-Based Fruit Management and Digital Marketplace**

Falful Bebashaye is an AI-assisted seasonal fruit management and digital marketplace application for Nepal. It helps farmers plan production, manage fruit batch inventory, and trade with buyers through a transparent timed digital auction, while administrators moderate the system.

This repository contains the Flutter client. The app is developed for **Android and Web only** — one Flutter codebase, two targets.

> Final Year Project — Bachelor of Information Technology (BIT), NCMT College.
> Author: Sastika Regmi · Supervisor: Kripesh Neupane

---

## Table of Contents

- [Project Overview](#project-overview)
- [User Roles](#user-roles)
- [Features](#features)
- [System Architecture](#system-architecture)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Environment Configuration](#environment-configuration)
- [Database Design (Supabase / PostgreSQL)](#database-design-supabase--postgresql)
- [Auction Rules](#auction-rules)
- [KNN Recommendation Module](#knn-recommendation-module)
- [Weather Integration](#weather-integration)
- [Development Workflow](#development-workflow)
- [Testing](#testing)
- [Building and Deployment](#building-and-deployment)
- [Scope and Limitations](#scope-and-limitations)
- [Roadmap](#roadmap)

---

## Project Overview

Seasonal fruit farmers in Nepal face poor production planning, weak grading and batch records, short shelf life, and limited access to buyers, which leads to post-harvest losses and low prices. Falful Bebashaye addresses this with one integrated system:

1. **Plan** — farmers keep farm, fruit, variety and season records, see weather information, and receive explainable production recommendations.
2. **Manage** — harvested fruit is recorded as batches with grade, quantity, unit, harvest season/date, storage condition and expiry/shelf life.
3. **Trade** — batches are sold through an English-style timed auction with a reserve price, minimum bid increments, server time and atomic bidding.
4. **Fulfil** — orders are confirmed, payment status is tracked (sandbox/manual in the prototype), and shipments are tracked.
5. **Trust** — notifications, reports, consent, recommendation feedback, moderation and audit trails keep the marketplace transparent.

The system is decision support, not autonomous decision-making: every recommendation is explainable, traceable to its inputs, and subject to the farmer's judgement and override.

## User Roles

| Role | Main responsibilities |
| --- | --- |
| **Farmer** | Manage farm/fruit/variety/season records, view weather, receive recommendations, create batches, create auctions, confirm orders, update shipment and payment status |
| **Buyer** | Browse batches and auctions, place bids, confirm orders, track shipments and payment status, view purchase history |
| **Administrator** | Manage users and roles, manage fruit categories, moderate auctions and reports, view system reports, system settings |

## Features

- Role-based registration and login (farmer, buyer, administrator)
- Farm, fruit, variety and season record management
- Weather display from an external weather API
- Explainable production recommendations:
    - expert-reviewed rule-based advice, and
    - a KNN (K-Nearest Neighbours) predictive model over historical farm records
- Recommendation feedback (accept / override / comment)
- Fruit batch inventory: grade, quantity, unit, harvest season/date, storage condition, expiry/shelf life
- Timed English-style auctions: reserve price, bid increments, start/end times, server time, atomic bid validation
- Order confirmation
- Sandbox / manual payment-status tracking (no real-money processing in the prototype)
- Shipment tracking
- Notifications, reports, consent management and audit trails
- Responsive UI for Android phones and Web browsers

## System Architecture

Client–server architecture:

```
┌─────────────────────────────┐        ┌──────────────────────────────────┐
│  Flutter Client             │        │  Supabase Backend                │
│  • Android app              │ HTTPS  │  • Auth (role-based accounts)    │
│  • Web app (responsive)     │◄──────►│  • PostgreSQL database           │
│                             │        │  • Storage (batch images)        │
│  State management + routing │        │  • Realtime (live bids)          │
└──────────────┬──────────────┘        │  • Edge Functions (KNN, rules)   │
               │                       └──────────────────────────────────┘
               │  HTTPS
               ▼
┌─────────────────────────────┐
│  External Weather API       │
│  temperature, rainfall,     │
│  humidity                   │
└─────────────────────────────┘
```

Key design rules:

- **Auction integrity lives in the database.** Reserve price, increment, no self-bidding and no late bids are enforced inside a single database transaction (PostgreSQL function), never only in the client.
- **Server time decides auction closing**, not the device clock.
- **Realtime is for display** (live bid updates); the transaction result is the source of truth.
- **Row Level Security (RLS)** enforces who can read/write each table, per role.

## Tech Stack

| Layer | Technology |
| --- | --- |
| Client | Flutter (Dart) — Android + Web only |
| Backend | Supabase (Auth, PostgreSQL, Storage, Realtime, Edge Functions) |
| Database | PostgreSQL |
| Weather | External weather API |
| Design | Canva |
| Version control | Git / GitHub |
| API testing | Postman |
| Diagrams | Draw.io / Microsoft Visio |

Suggested Flutter packages (confirm versions at setup time):

- `supabase_flutter` — Supabase client
- State management: Riverpod or Provider (pick one and stay consistent)
- Routing: `go_router`
- HTTP: `dio` or `http` (weather API)
- Local storage: `shared_preferences` / `hive` (light caching only; no full offline mode)

## Project Structure

Feature-first structure, shared code separated from features:

```
lib/
├── main.dart
├── app.dart                  # MaterialApp, theme, router
├── core/
│   ├── config/               # env, constants
│   ├── theme/                # colours, typography
│   ├── widgets/              # shared widgets
│   └── utils/                # formatters, validators
├── services/
│   ├── supabase_service.dart
│   ├── weather_service.dart
│   └── knn_service.dart      # calls Edge Function / local fallback
└── features/
    ├── auth/                 # login, register, role selection
    ├── farmer/
    │   ├── farm/             # farm, fruit, variety, season records
    │   ├── recommendation/   # advice + explanation + feedback
    │   └── batch/            # batch inventory
    ├── auction/              # list, detail, create, bidding
    ├── order/               # confirmation, payment status, shipment
    ├── buyer/                # browse, bids, purchase history
    ├── admin/                # users, categories, reports, moderation
    └── notification/
```

Each feature keeps its own `data/`, `domain/` (models) and `presentation/` (screens, widgets, providers) folders as it grows. Do not add iOS, desktop or other platform folders to the project; Android and Web are the only supported targets.

## Getting Started

### Prerequisites

- Flutter SDK (stable channel) with Android and Web enabled
- Android Studio / Android SDK, and a device or emulator
- A Chromium-based browser for Web runs
- A Supabase project (free tier is enough for the prototype)
- A weather API key

Verify your setup:

```bash
flutter doctor
flutter devices
```

### Create / clone the project

```bash
# New project (Android + Web only)
flutter create --platforms=android,web falful_bebashaye

# Or clone the existing repository
git clone <repository-url>
cd falful_bebashaye
flutter pub get
```

### Run the app

```bash
# Android
flutter run -d <android-device-id>

# Web (Chrome)
flutter run -d chrome
```

## Environment Configuration

Never hard-code secrets in source code. Pass configuration at run/build time:

```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://<project-ref>.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=<anon-key> \
  --dart-define=WEATHER_API_KEY=<weather-api-key>
```

Read them in Dart with `String.fromEnvironment('SUPABASE_URL')`, etc. The Supabase **anon key** is safe for the client only because RLS policies protect the data — the `service_role` key must never ship in the app.

## Database Design (Supabase / PostgreSQL)

Core tables (extend during requirement elicitation; fruit list, pilot district and grading criteria are agreed with the supervisor):

| Table | Purpose |
| --- | --- |
| `profiles` | User profile linked to Supabase Auth, with `role` (farmer / buyer / admin) |
| `farms` | Farm records owned by a farmer (location, district, altitude) |
| `fruits` / `varieties` / `seasons` | Reference data managed by admin |
| `farm_records` | Historical production records used by the KNN model, with outcome |
| `batches` | Fruit batches: grade, quantity, unit, harvest date/season, storage condition, expiry |
| `auctions` | Auction per batch: reserve price, increment, start/end time, status |
| `bids` | Every bid placed (audit trail), with server timestamp |
| `orders` | Confirmed order after auction closes |
| `payments` | Sandbox/manual payment status per order |
| `shipments` | Shipment status per order |
| `recommendations` | Generated advice, explanation inputs, farmer feedback |
| `notifications` | In-app notifications |
| `audit_logs` | Important changes for moderation and traceability |

Enable **Row Level Security** on every table. Typical policies:

- Farmers can create/update only their own farms, batches and auctions.
- Buyers can read open auctions and insert bids, but cannot bid on their own auctions.
- Only the system (database function) can close an auction and create the winning order.
- Admins can read all records and moderate.

## Auction Rules

English-style timed auction, enforced atomically in PostgreSQL:

1. A bid must be **at or above the reserve price** (first bid) and at least **current highest bid + minimum increment** afterwards.
2. A farmer **cannot bid on their own auction**.
3. Bids after the **server-side end time** are rejected.
4. Equal or lower bids are rejected; the highest valid bid at closing wins.
5. Every accepted and rejected bid attempt is written to the audit trail.

Implement bidding as a PostgreSQL function (RPC) so validation and insertion happen in one transaction, preventing race conditions when two buyers bid at the same moment:

```sql
-- Sketch only: implement and test the full function in Supabase SQL editor.
create or replace function place_bid(p_auction_id uuid, p_amount numeric)
returns jsonb
language plpgsql
security definer
as $$
declare
  v_auction auctions%rowtype;
  v_highest numeric;
begin
  select * into v_auction from auctions where id = p_auction_id for update;
  if v_auction.status <> 'open' or now() > v_auction.end_time then
    return jsonb_build_object('ok', false, 'reason', 'auction_closed');
  end if;
  if v_auction.farmer_id = auth.uid() then
    return jsonb_build_object('ok', false, 'reason', 'self_bidding_not_allowed');
  end if;
  select coalesce(max(amount), 0) into v_highest
    from bids where auction_id = p_auction_id;
  if p_amount < v_auction.reserve_price
     or p_amount < v_highest + v_auction.min_increment then
    return jsonb_build_object('ok', false, 'reason', 'bid_too_low');
  end if;
  insert into bids (auction_id, buyer_id, amount)
  values (p_auction_id, auth.uid(), p_amount);
  return jsonb_build_object('ok', true);
end;
$$;
```

The Flutter client calls this via `supabase.rpc('place_bid', ...)` and listens to Realtime changes on `bids` for the live price display.

## KNN Recommendation Module

The predictive component is a **K-Nearest Neighbours** classifier that recommends a fruit/variety for a farmer's conditions, based on similar historical farm records. It runs in a Supabase Edge Function (or a small backend service) so the dataset stays server-side.

**Input features:** district/location, altitude, season, soil type (where available), and weather values (average temperature, rainfall, humidity). Categorical features are encoded numerically; numeric features are normalised.

**Algorithm:**

1. Accept farmer input (farm location, altitude, season, intended fruit/variety, soil type).
2. Fetch weather data for the location.
3. Preprocess: clean missing values, encode categoricals, normalise numerics.
4. Load historical farm records with known successful outcomes.
5. Compute Euclidean distance to every record:
   `d(x, y) = √[ Σ (xᵢ − yᵢ)² ]`
6. Sort by distance and select the K nearest neighbours (odd K, e.g. K = 5, validated during testing).
7. Majority vote: the most frequent successful fruit/variety among neighbours is the recommendation; vote share is the confidence.
8. If confidence ≥ threshold, show the recommendation **with its explanation** (the similar records and their outcomes). Otherwise, show expert rule-based advice and state that similar data is insufficient.
9. Save farmer feedback (accept / override / comment) to improve the dataset.

KNN suits this prototype because it needs no training phase, works with a small pilot dataset, and its reasoning is transparent — the nearest similar farms are the explanation.

## Weather Integration

- Fetch current/seasonal weather (temperature, rainfall, humidity) for the farm location from the external weather API.
- Cache responses briefly to limit API calls; show the fetch time in the UI.
- Weather values feed both the farmer's weather screen and the KNN feature vector.
- Handle API failure gracefully: show last known data or a clear "weather unavailable" state; never block core trading on weather.

## Development Workflow

The project follows **Agile with Scrum practices**: short iterations, module by module, reviewed with stakeholders.

1. Create a feature branch: `git checkout -b feature/<module-name>`
2. Build the module (UI → service → database/RLS) for both Android and Web layouts.
3. Test on an Android device/emulator **and** in Chrome; check responsive behaviour (phone width and desktop width).
4. Run `flutter analyze` and `flutter test` before committing.
5. Commit with a clear message, push, and open a pull request for review.
6. Never commit secrets, API keys or the Supabase `service_role` key.

## Testing

- **Unit tests:** bid validation logic, KNN distance/voting, formatters, validators.
- **Widget tests:** login, batch form, auction detail, bid dialog.
- **Database tests:** `place_bid` rules — below reserve, below increment, equal bid, self-bid, late bid, concurrent bids.
- **Manual evaluation:** functional test cases plus usability, performance and security criteria, followed by user-acceptance evaluation (perceived usefulness, ease of use, trust, intention to use).

```bash
flutter analyze
flutter test
```

## Building and Deployment

```bash
# Android release APK / App Bundle
flutter build apk --release \
  --dart-define=SUPABASE_URL=... \
  --dart-define=SUPABASE_ANON_KEY=... \
  --dart-define=WEATHER_API_KEY=...

flutter build appbundle --release # for Play Store, if published

# Web release (output in build/web)
flutter build web --release \
  --dart-define=SUPABASE_URL=... \
  --dart-define=SUPABASE_ANON_KEY=... \
  --dart-define=WEATHER_API_KEY=...
```

Deploy `build/web` to any static host (e.g. Netlify, Firebase Hosting, Vercel). Configure SPA fallback routing so deep links (e.g. `/auction/:id`) serve `index.html`.

## Scope and Limitations

In scope (prototype/MVP): selected seasonal fruits and a limited pilot group in Nepal; Android and Web clients; sandbox/manual payment-status tracking.

Out of scope:

- Real-money payment processing
- Replacing cold-chain, storage or transport infrastructure
- Guaranteeing prices, sales or increased farmer income
- Autonomous agronomic decisions
- Covering all fruits, varieties or districts of Nepal
- Physical verification of self-reported grade, quantity or storage condition
- Full offline functionality (core trading needs internet)
- iOS and desktop platforms

## Roadmap

- [ ] Requirement elicitation: confirm fruit list, pilot district, grading criteria with supervisor
- [ ] Supabase schema, RLS policies and `place_bid` function
- [ ] Auth and role-based navigation (Android + Web)
- [ ] Farm / fruit / variety / season records
- [ ] Weather screen
- [ ] Rule-based recommendations + feedback
- [ ] Batch inventory
- [ ] Auctions with realtime bidding
- [ ] Orders, payment-status and shipment tracking
- [ ] Admin moderation, reports, audit trails
- [ ] KNN Edge Function and explanation UI
- [ ] Testing and user-acceptance evaluation

---

*Falful Bebashaye — plan production, manage batches, trade transparently.*