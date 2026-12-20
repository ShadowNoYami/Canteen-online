<a id="en"></a>

<div align="center">

<img src="assets/logo.png" alt="Canteen Online logo" width="96" />

# Canteen Online

**Accessible, allergen-aware school and college canteen ordering — built with Flutter**

[![Flutter](https://img.shields.io/badge/Flutter-3.35.3-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.2.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS-3DDC84?logo=android&logoColor=white)](#tech-stack--architecture)
[![Status](https://img.shields.io/badge/Status-MVP-F57C00)](#roadmap)

**[English](#en) | [Русский](#ru)**

</div>

---

## Table of Contents

- [About & Mission](#about--mission)
- [Problem & Solution](#problem--solution)
- [Key Features & Built-in Accessibility](#key-features--built-in-accessibility)
- [Screenshots & Demo](#screenshots--demo)
- [Tech Stack & Architecture](#tech-stack-and-architecture)
- [Getting Started](#getting-started)
- [Target Audience, Business Model & Budget](#target-audience-business-model--budget)
- [Roadmap](#roadmap)
- [Author & Academic Context](#author--academic-context)

---

## About & Mission

**Canteen Online** is an inclusive mobile ordering prototype for school and college canteens, developed as a cross-platform Flutter application (package name: `smart_canteen`).

**Status:** Early working MVP under active refinement, preparing for pilot testing in a real educational canteen.

**Mission:** Create an accessible, safe, and inclusive digital environment for school and college meal service — giving every student, including children and learners with special needs, equal and stress-free access to food during short breaks.

> **Transparency note:** This repository contains the client-side MVP prototype. Menu items are hardcoded in memory, checkout and QR pickup confirmation are currently simulated on the device, and the app UI and speech engines are currently configured for Russian (`ru-RU`). Planned production capabilities are clearly separated from implemented features below.

---

## Problem & Solution

| Area | Before (Traditional Canteen) | After (Canteen Online Vision) |
| :--- | :--- | :--- |
| **Time & queues** | Short 10–15 minute breaks and long checkout lines leave students stressed and unable to finish a meal. | Advance ordering and payment from a phone for a chosen break slot, with a target 5-second QR pickup at the serving line. *(Slot selection is in the MVP; real payment and dynamic QR scanning are on the roadmap.)* |
| **Food safety** | No fast, transparent access to exact ingredients creates serious risks for students with food allergies. | Full ingredient lists and high-visibility allergen warning banners on every dish screen, plus spoken allergen alerts when voice mode is enabled. *(Implemented in MVP.)* |
| **Accessibility** | Standard canteen flows and generic food apps ignore students with visual or motor impairments. | Built-in controls that work independently of OS accessibility settings: voice search/ordering, instant `A-` / `A+` text scaling, built-in TTS readout, large touch targets, and emoji-based comprehension feedback. *(Implemented in MVP.)* |
| **Administration** | Manual queues, heavy peak-hour load on kitchen staff, and limited transparency for parents. | Predictable order flow by break slot, simple staff workflow requiring minimal training, transparent reporting, and higher parent trust. *(Backend and reporting dashboard are on the roadmap.)* |

---

## Key Features & Built-in Accessibility

Guided by digital accessibility principles (including **WCAG** and **GOST R 52872-2019**), all assistive controls live directly inside the app rather than relying on system-wide phone settings.

### Implemented in Current MVP

- **Built-in accessibility (`InclusiveAppBar`):**
  - **Voice control & ordering (`speech_to_text` + `permission_handler`):** Floating **"Сказать" (Speak)** button launches a Russian (`ru-RU`) listening dialog (`30s` max, `2s` pause). Recognizing a dish word adds the item straight to the cart; recognizing category roots or common typos (e.g. `суп`, `напит`/`пить`, `выпеч`/`выпич`/`десерт`) opens that category automatically.
  - **Text scaling (`A-` / `A+`):** Adjusts global font size from `0.8x` to `1.6x` (in `0.1` steps) across the entire app via `MediaQuery` and `TextScaler.linear`.
  - **Built-in voice readout (`flutter_tts`):** Toggleable global voice mode (`ru-RU`, rate `0.65`, pitch `1.0`). Announces screen transitions and automatically reads out the dish name, price in KZT (`₸`), and allergens when opening a dish page.
  - **Child-friendly UX & emotional feedback:** Large touch targets (e.g. full-width CTAs, icon-led categories) and a quick emoji comprehension prompt (*"Понял"* / *"Не понял"* / *"Сложно"*) with instant confirmation feedback. *(Responses are shown via `SnackBar` and not yet stored.)*
- **Menu browsing & allergen transparency:**
  - Animated splash screen (`BootstrapPage`) and simplified one-tap entry screen (`LoginPage`).
  - Auto-advancing banner carousel, 4 category shortcuts (**Супы / Soups**, **Второе / Mains**, **Напитки / Drinks**, **Выпечка / Bakery**), and a popular dishes grid.
  - Preloaded catalog of **12 dishes** priced in Kazakhstani tenge (`250–1,200 ₸`) with full ingredient lists, allergen warnings (e.g. lactose, gluten, egg, red berries, citrus, honey), and graceful icon fallbacks (`errorBuilder`) when network images fail to load.
- **Cart & pickup flow (client-side):**
  - Grouped `CartItem` cart with quantity `+` / `-` controls, item removal, clear-cart action, and live total calculation in `₸`.
  - Tab state preservation via `IndexedStack` so switching between **Menu** and **Cart** keeps scroll position and UI state intact.
  - Pickup time slot selector (`12:15`, `12:30 (Перерыв)`, `13:00`, `13:45`).
  - Simulated checkout confirmation screen (`SuccessScreen`) with a **static QR-code mockup** (`Icons.qr_code_2`) and one-tap return to the menu tab.

### Planned (Not Yet in Code)

- Live online payment gateway (cards, local payment systems, or school balance).
- Backend-generated unique QR codes and a staff scanner workflow for ~5-second order pickup.
- Accounts & authentication (students, parents, canteen staff, administrators) and persistent local storage for cart and accessibility settings.
- Persistent storage and analytics dashboard for emoji feedback and daily order reporting.
- Personal allergen profiles with automatic dish filtering/warnings across the catalog.
- Kazakh (`kk-KZ`) and English (`en-US`) UI and voice localization.
- Cached or bundled dish imagery for full offline operation.
- Formal accessibility audit against **WCAG 2.1** and **GOST R 52872-2019**.

---

## Screenshots & Demo

No UI screenshots are committed to the repository yet. Once captured from a physical device or emulator, place them in `docs/screenshots/` and uncomment the table below:

<!--
| Home & Voice Order | Category & Popular Menu | Dish Details & Allergens | Cart & Pickup Slot | QR Pickup Screen |
| :---: | :---: | :---: | :---: | :---: |
| ![Home](docs/screenshots/home.png) | ![Category](docs/screenshots/category.png) | ![Details](docs/screenshots/details.png) | ![Cart](docs/screenshots/cart.png) | ![QR Success](docs/screenshots/qr_success.png) |
-->

*Recommended demo flow for presentations:* toggle `A+` scaling -> enable TTS voice mode -> open a dish to hear allergen warnings -> order a dish by voice -> adjust quantity in cart -> pick a break slot -> show the confirmation QR mockup.

---

## Tech Stack & Architecture

### Core Stack & Verified Dependencies

- **Framework:** Flutter `3.35.3` stable (`>=3.24.0` in `pubspec.lock`)
- **Language / SDK:** Dart `>=3.2.0 <4.0.0` declared in `pubspec.yaml` (`>=3.9.0 <4.0.0` resolved in `pubspec.lock`)
- **Design System:** Material Design (`uses-material-design: true`)

| Package | `pubspec.yaml` | Resolved (`pubspec.lock`) | Purpose |
| :--- | :---: | :---: | :--- |
| `flutter` | SDK | SDK | Cross-platform UI framework |
| `cupertino_icons` | `^1.0.6` | `1.0.9` | Standard Cupertino icon set |
| `speech_to_text` | `^7.3.0` | `7.3.0` | Voice recognition for dish & category ordering (`ru_RU`) |
| `permission_handler` | `^12.0.1` | `12.0.1` | Runtime microphone permission requests |
| `flutter_tts` | `^4.2.2` | `4.2.5` | Text-to-speech screen & allergen readout (`ru-RU`) |
| `flutter_test` *(dev)* | SDK | SDK | Automated testing framework |
| `flutter_lints` *(dev)* | `^3.0.0` | `3.0.2` | Recommended Dart/Flutter static analysis rules |

### Architecture Summary

- **State management:** Built-in Flutter `ValueNotifier` + `ValueListenableBuilder` (no external state-management packages):
  - `textScaleNotifier` (`lib/main.dart`) — global font scale factor (`0.8`–`1.6`).
  - `autoVoiceNotifier` & `globalTts` (`lib/inclusive_widgets.dart`) — global TTS toggle and shared synthesizer instance.
  - `cartNotifier` (`lib/app_state.dart`) — in-memory `List<CartItem>` mutated via `addToCart`, `removeFromCart`, `removeCartItemAt`, and `clearCart`.
- **Routing / navigation:** Imperative `Navigator` with `MaterialPageRoute` (`push`, `pushReplacement`, `pop`, `popUntil`) and a two-tab `IndexedStack` shell inside `MainNavigation` (with `MainNavigation.switchToHome` for returning from order confirmation).
- **Local storage & backend:** None yet. Menu catalog (`allDishes`), cart items, and accessibility settings are kept strictly in memory and reset when the app restarts.
- **Networking:** Dish and carousel photos are loaded via `Image.network` from Unsplash URLs with icon placeholders on error (`errorBuilder`). No REST API or database client is currently connected.
- **Platform support & permissions:**
  - **Android** (`android/app/src/main/AndroidManifest.xml`): `RECORD_AUDIO`, `INTERNET`, and `<queries>` intent for `android.speech.RecognitionService` (required for Android 11+ / API 30+). App label: `Canteen Online`.
  - **iOS** (`ios/Runner/Info.plist`): `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription`. Display name: `Canteen Online`.
  - **Other targets:** Default Flutter template directories exist for `web/`, `windows/`, `macos/`, and `linux/`, though Android and iOS are the primary configured targets (Linux has no native plugin entries for the voice packages; macOS `Info.plist` does not yet declare microphone/speech keys).

### Project Structure

```text
Canteen-online/
├── android/                  # Android config (RECORD_AUDIO, RecognitionService query)
├── ios/                      # iOS config (microphone & speech recognition usage strings)
├── assets/
│   └── logo.png              # App bar logo asset
├── lib/
│   ├── main.dart             # App entry point (SmartCanteenApp), theme, global textScaleNotifier
│   ├── bootstrap_page.dart   # Animated splash screen (2.5s fade-in, cancellable Timer)
│   ├── login_page.dart       # Simplified one-button entry screen for the MVP
│   ├── main_navigation.dart  # BottomNavigationBar shell using IndexedStack (Menu / Cart)
│   ├── home_page.dart        # Carousel, categories, popular grid, emoji feedback, voice ordering
│   ├── home_types_page.dart  # Category-filtered dish grid
│   ├── details_page.dart     # Dish details, allergen banner, composition, auto-TTS readout
│   ├── cart_page.dart        # Grouped cart (+/- qty), break time picker, simulated QR SuccessScreen
│   ├── inclusive_widgets.dart# Shared InclusiveAppBar (logo, TTS toggle, A- / A+ controls)
│   └── app_state.dart        # Dish & CartItem models, cart helpers, 12 hardcoded dishes
├── test/
│   └── widget_test.dart      # 16 unit tests (Dish, CartItem, catalog integrity, cart logic)
├── analysis_options.yaml     # flutter_lints configuration
├── pubspec.yaml              # Package metadata & dependencies (name: smart_canteen)
└── pubspec.lock              # Locked dependency & SDK versions
```

### Tests & Static Analysis

`test/widget_test.dart` contains **16 unit tests** covering:
- `Dish` and `CartItem` model defaults and field initialization.
- `allDishes` integrity (non-empty list, unique IDs, valid 4 categories, positive prices).
- Cart state operations (`addToCart` insertion and quantity increment, `removeFromCart` decrement and deletion at qty `1`, `removeCartItemAt`, `clearCart`, and total price calculation).

*(Note: widget/integration tests for UI flows are planned.)*

---

## Getting Started

### Prerequisites

- **Flutter SDK** `3.24.0+` (recommended: `3.35.3` stable to match `pubspec.lock`).
- **Dart SDK** `3.9.0+` (bundled with Flutter `3.35.3`; `pubspec.yaml` specifies `>=3.2.0 <4.0.0`).
- **Android Studio / Xcode** and an Android/iOS emulator or physical device.
- A **physical device** with a microphone and Russian speech pack installed is strongly recommended to test `speech_to_text` and `flutter_tts`.
- **No `.env` file or API keys are required** for the current MVP.

### Installation & Run

```bash
# 1. Clone the repository
git clone https://github.com/ShadowNoYami/Canteen-online.git
cd Canteen-online

# 2. Fetch dependencies
flutter pub get

# 3. Run static analysis
flutter analyze

# 4. Run unit tests
flutter test

# 5. Launch the app on a connected device or emulator
flutter run
```

> **Note for store builds:** Current template identifiers still use `com.example.task_1` (`android/app/build.gradle.kts`) and `task_1` (`ios/Runner/Info.plist` `CFBundleName`), and Android release builds are signed with debug keys. Replace these with production bundle IDs and release signing configs prior to Google Play / App Store publishing.

---

## Target Audience, Business Model & Budget

### Target Audience

| Segment | Value Proposition | Pricing |
| :--- | :--- | :--- |
| **Students (schools & colleges)** | Time saved on 10–15 min breaks, allergen safety, barrier-free ordering via voice and scaled UI. | **Free** |
| **Schools, colleges & canteen operators** | Predictable order flows, lower staff workload (simple interface requiring minimal training), transparent reporting, higher parent trust. | **B2B subscription** |

### Monetization Model

- **Free for students and parents.**
- **Primary (B2B):** Recurring subscription paid by educational institutions to use the platform.
- **Future expansion:** Small order transaction fee and partnerships with healthy-food suppliers.

### Estimated Pilot & Launch Budget: `100,000 – 300,000 KZT`

Covers:
1. Finalizing the MVP (backend, real QR generation, payment integration).
2. Server hosting and initial infrastructure setup.
3. Publishing to Google Play and App Store (developer accounts and release setup).
4. On-site QR signage and student onboarding materials.
5. Technical support during the pilot launch phase.

### Scalability

The single Flutter codebase covers both Android and iOS, keeping maintenance costs low. Once validated at one canteen, the platform can scale from a single school to a city-wide or regional network, and its self-contained accessibility controls (`InclusiveAppBar`, voice ordering, `A+/A-` scaling, TTS alerts) can be reused across other educational and youth-facing apps.

---

## Roadmap

### Completed in MVP Prototype
- [x] Core Flutter cross-platform app (`smart_canteen` / **Canteen Online**) for Android & iOS
- [x] Animated splash screen, one-tap entry, category browsing, popular grid, and 12-dish catalog (KZT)
- [x] Ingredient transparency and high-contrast allergen warning banners
- [x] Built-in `A-` / `A+` global text scaling (`0.8x`–`1.6x`)
- [x] Built-in `ru-RU` TTS voice toggle and automatic dish/allergen readout
- [x] Voice ordering & category navigation (`speech_to_text` + Android/iOS permissions)
- [x] Child-friendly emoji comprehension prompt (`SnackBar` confirmation)
- [x] Grouped `CartItem` cart with quantity controls, pickup time slot selector, and `IndexedStack` state preservation
- [x] Automated unit tests (16 unit tests in `test/widget_test.dart`)

### Next Milestones
- [ ] **Phase 1 — Polish MVP:** persist cart & accessibility settings locally, cache dish images offline, replace `com.example.task_1` identifiers, add widget tests, implement real dynamic QR generation (`qr_flutter` or equivalent) and real payment integration, add `kk-KZ` and `en-US` localization, conduct WCAG / GOST R 52872-2019 audit.
- [ ] **Phase 2 — Pilot Launch:** deploy backend & staff order-pickup scanner in one educational institution, collect real feedback (including emoji comprehension analytics), measure queue reduction and ~5-second QR pickup speed.
- [ ] **Phase 3 — School Infrastructure Integration:** connect with electronic student passes and **Smart School** systems; introduce role-based accounts (student, parent, kitchen staff, admin) and allergen-profile filtering.
- [ ] **Phase 4 — Scale & Reuse:** expand menu catalog and healthy-food supplier partnerships, scale from one school to a city/regional network, and package the accessibility module for reuse in other youth services.

---

## Author & Academic Context

- **Author / Developer:** Rassul Gafurov (GitHub: [@ShadowNoYami](https://github.com/ShadowNoYami))
- **Institution:** Zhambyl Polytechnic Higher College, Taraz, Kazakhstan
- **Program / Specialty:** Software Development
- **Academic Advisor:** Aida Sabetbayevna Imanaliyeva
- **Repository:** [github.com/ShadowNoYami/Canteen-online](https://github.com/ShadowNoYami/Canteen-online)

*No `LICENSE` file is currently included in this repository. All rights reserved by the author unless otherwise specified.*

---

<a id="ru"></a>

<div align="center">

<img src="assets/logo.png" alt="Логотип Canteen Online" width="96" />

# Canteen Online

**Инклюзивная онлайн-столовая для школ и колледжей на Flutter**

[![Flutter](https://img.shields.io/badge/Flutter-3.35.3-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%3E%3D3.2.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Платформы](https://img.shields.io/badge/Платформы-Android%20%7C%20iOS-3DDC84?logo=android&logoColor=white)](#стек-технологий-и-архитектура)
[![Статус](https://img.shields.io/badge/Статус-MVP-F57C00)](#дорожная-карта-roadmap)

**[English](#en) | [Русский](#ru)**

</div>

---

## Содержание

- [О проекте и миссия](#о-проекте-и-миссия)
- [Проблема и решение](#проблема-и-решение)
- [Ключевые функции и встроенная инклюзивность](#ключевые-функции-и-встроенная-инклюзивность)
- [Скриншоты и демо](#скриншоты-и-демо)
- [Стек технологий и архитектура](#стек-технологий-и-архитектура)
- [Быстрый старт](#быстрый-старт)
- [Целевая аудитория, бизнес-модель и бюджет](#целевая-аудитория-бизнес-модель-и-бюджет)
- [Дорожная карта (Roadmap)](#дорожная-карта-roadmap)
- [Автор и академический контекст](#автор-и-академический-контекст)

---

## О проекте и миссия

**Canteen Online** — прототип инклюзивного мобильного приложения для организации питания в школах и колледжах, разработанный на Flutter (имя пакета в `pubspec.yaml`: `smart_canteen`).

**Статус:** начальная рабочая версия (MVP) на стадии доработки и подготовки к пилотному тестированию в реальной столовой.

**Миссия:** создание доступной, безопасной и инклюзивной цифровой среды для питания в учебных заведениях с равными возможностями для всех учащихся, включая детей и студентов с особыми потребностями.

> **Важное уточнение по текущему коду:** в репозитории размещён клиентский прототип MVP. Меню хранится в памяти приложения, оплата и QR-код выдачи пока имитируются на уровне интерфейса, а UI и речевые движки настроены на русский язык (`ru-RU`). Ниже реализованные функции строго отделены от запланированных.

---

## Проблема и решение

| Аспект | Было (традиционная столовая) | Стало (целевое решение Canteen Online) |
| :--- | :--- | :--- |
| **Логистика и время** | Короткие перемены (10–15 минут) и длинные очереди создают стресс и не дают учащимся спокойно поесть. | Предзаказ и оплата со смартфона к нужной перемене, выдача по QR-коду ориентировочно за 5 секунд без кассы и очередей. *(Выбор времени реализован в MVP; реальная оплата и динамический QR — в Roadmap.)* |
| **Безопасность питания** | Нет быстрого и прозрачного доступа к точному составу блюд, что критично при пищевых аллергиях. | Прозрачный состав каждого блюда, заметный блок предупреждения об аллергенах и их озвучка при включённом голосовом режиме. *(Реализовано в MVP.)* |
| **Барьеры доступности** | Обычные столовые и стандартные приложения не адаптированы для детей с нарушениями зрения или моторики. | Встроенные инструменты, работающие независимо от системных настроек телефона: голосовой заказ, масштабирование `A-`/`A+`, встроенная озвучка, крупные кнопки и обратная связь через смайлы. *(Реализовано в MVP.)* |
| **Управление столовой** | Перегрузка персонала в часы пик и отсутствие удобного контроля для родителей. | Предсказуемый поток заказов по слотам перемен, простой интерфейс для персонала без долгого обучения, прозрачная отчётность и рост доверия родителей. *(Серверная часть и аналитика — в Roadmap.)* |

---

## Ключевые функции и встроенная инклюзивность

Приложение ориентируется на принципы цифровой доступности (в том числе **ГОСТ Р 52872-2019** и **WCAG**). Все вспомогательные функции встроены непосредственно в интерфейс и работают независимо от системных настроек смартфона.

### Реализовано в текущем MVP

- **Встроенная доступность (`InclusiveAppBar`):**
  - **Голосовое управление и заказ (`speech_to_text` + `permission_handler`):** кнопка **«Сказать»** открывает диалог прослушивания (`ru-RU`, до 30 с, пауза 2 с). По словам из названия блюдо сразу добавляется в корзину, а по корням категорий, синонимам и частым опечаткам (например, `суп`, `напит`/`пить`, `выпеч`/`выпич`/`десерт`) открывается нужный раздел.
  - **Масштабирование интерфейса (`A-` / `A+`):** мгновенное изменение масштаба шрифта во всём приложении в диапазоне `0.8x–1.6x` с шагом `0.1` через `MediaQuery` и `TextScaler.linear`.
  - **Встроенная озвучка (`flutter_tts`):** глобальный переключатель голосового режима (`ru-RU`, скорость `0.65`, тон `1.0`). Озвучивает смену экрана и автоматически зачитывает название, цену в тенге (`₸`) и аллергены при открытии карточки блюда.
  - **Дружелюбный детский UX:** крупные зоны нажатия, наглядные иконки категорий и быстрый опрос понятности с эмоциональными маркерами (**«Понял»**, **«Не понял»**, **«Сложно»**). *(Ответы отображаются через `SnackBar`; сохранение и аналитика запланированы.)*
- **Каталог меню и контроль аллергенов:**
  - Анимированный экран загрузки (`BootstrapPage`) и упрощённый вход одной кнопкой (`LoginPage`).
  - Автоматическая карусель баннеров, 4 категории (**Супы**, **Второе**, **Напитки**, **Выпечка**) и сетка популярных блюд.
  - Демо-каталог из **12 блюд** с реалистичными ценами для Казахстана (`250–1 200 ₸`), полным составом, предупреждениями об аллергенах (лактоза, глютен, яйцо, красные ягоды, цитрусовые, мёд) и резервными иконками (`errorBuilder`) при сбое загрузки фото.
- **Корзина и оформление заказа (на клиенте):**
  - Модель `CartItem` с группировкой одинаковых позиций, кнопками `+` / `-`, удалением позиции, очисткой корзины и автоматическим расчётом суммы в `₸`.
  - Сохранение состояния вкладок (**Меню** / **Корзина**) через `IndexedStack`.
  - Выбор времени выдачи (`12:15`, `12:30 (Перерыв)`, `13:00`, `13:45`).
  - Экран подтверждения заказа (`SuccessScreen`) с **макетом QR-кода** (`Icons.qr_code_2`) и возвратом на вкладку меню.

### Запланировано (пока нет в коде)

- Реальный платёжный шлюз (карты, локальные платёжные сервисы, школьный баланс).
- Генерация уникальных динамических QR-кодов заказа и модуль сканирования для линии раздачи (выдача за ~5 секунд).
- Авторизация и роли (ученик, родитель, сотрудник столовой, администратор), а также локальное сохранение корзины и настроек доступности.
- Хранение и дашборд аналитики по оценкам понятности (смайлам) и отчётности по заказам.
- Персональные профили аллергенов с автоматической фильтрацией/блокировкой опасных блюд.
- Локализация интерфейса и голоса на казахский (`kk-KZ`) и английский (`en-US`) языки.
- Кэширование или локальные изображения для полноценной работы офлайн.
- Формальный аудит доступности на соответствие **ГОСТ Р 52872-2019** и **WCAG 2.1**.

---

## Скриншоты и демо

В репозитории пока нет скриншотов интерфейса. После съёмки на устройстве или эмуляторе поместите их в `docs/screenshots/` и раскомментируйте таблицу ниже:

<!--
| Главная и голосовой заказ | Категория и меню | Карточка блюда и аллергены | Корзина и время выдачи | Экран QR-кода |
| :---: | :---: | :---: | :---: | :---: |
| ![Главная](docs/screenshots/home.png) | ![Категория](docs/screenshots/category.png) | ![Блюдо](docs/screenshots/details.png) | ![Корзина](docs/screenshots/cart.png) | ![QR-код](docs/screenshots/qr_success.png) |
-->

*Рекомендуемый сценарий демонстрации:* увеличить шрифт кнопкой `A+` -> включить озвучку -> открыть карточку блюда (прозвучат цена и аллергены) -> заказать блюдо голосом -> изменить количество в корзине -> выбрать перемену -> показать экран подтверждения с QR-макетом.

---

## Стек технологий и архитектура

### Основной стек и фактические зависимости

- **Фреймворк:** Flutter `3.35.3` stable (`>=3.24.0` в `pubspec.lock`)
- **Язык / SDK:** Dart `>=3.2.0 <4.0.0` указано в `pubspec.yaml` (`>=3.9.0 <4.0.0` разрешено в `pubspec.lock`)
- **Дизайн-система:** Material Design (`uses-material-design: true`)

| Пакет | `pubspec.yaml` | Версия в `pubspec.lock` | Назначение |
| :--- | :---: | :---: | :--- |
| `flutter` | SDK | SDK | Кроссплатформенный UI-фреймворк |
| `cupertino_icons` | `^1.0.6` | `1.0.9` | Стандартный набор иконок Cupertino |
| `speech_to_text` | `^7.3.0` | `7.3.0` | Распознавание речи для голосового заказа (`ru_RU`) |
| `permission_handler` | `^12.0.1` | `12.0.1` | Запрос разрешения на доступ к микрофону |
| `flutter_tts` | `^4.2.2` | `4.2.5` | Синтез речи для озвучки экранов и аллергенов (`ru-RU`) |
| `flutter_test` *(dev)* | SDK | SDK | Фреймворк тестирования |
| `flutter_lints` *(dev)* | `^3.0.0` | `3.0.2` | Правила статического анализа Dart/Flutter |

### Архитектурные решения

- **Управление состоянием:** встроенные в Flutter `ValueNotifier` и `ValueListenableBuilder` (без сторонних state-management библиотек):
  - `textScaleNotifier` (`lib/main.dart`) — глобальный масштаб текста (`0.8`–`1.6`).
  - `autoVoiceNotifier` и `globalTts` (`lib/inclusive_widgets.dart`) — состояние голосового режима и общий экземпляр TTS.
  - `cartNotifier` (`lib/app_state.dart`) — корзина `List<CartItem>` в памяти и функции `addToCart`, `removeFromCart`, `removeCartItemAt`, `clearCart`.
- **Навигация / роутинг:** стандартный `Navigator` с `MaterialPageRoute` (`push`, `pushReplacement`, `pop`, `popUntil`) и две вкладки в `MainNavigation` на базе `IndexedStack` (с методом `MainNavigation.switchToHome` для возврата в меню после заказа).
- **Локальное хранилище и бэкенд:** пока отсутствуют. Список блюд (`allDishes`), корзина и настройки доступности хранятся в оперативной памяти и сбрасываются при перезапуске приложения.
- **Работа с сетью:** изображения баннеров и блюд загружаются по HTTPS через `Image.network` (Unsplash) с запасной иконкой в `errorBuilder`. REST API и база данных ещё не подключены.
- **Платформы и разрешения:**
  - **Android** (`android/app/src/main/AndroidManifest.xml`): `RECORD_AUDIO`, `INTERNET`, секция `<queries>` для `android.speech.RecognitionService` (обязательно для Android 11+ / API 30+). Имя приложения: `Canteen Online`.
  - **iOS** (`ios/Runner/Info.plist`): ключи `NSMicrophoneUsageDescription` и `NSSpeechRecognitionUsageDescription`. Отображаемое имя: `Canteen Online`.
  - **Прочие каталоги:** присутствуют шаблоны `web/`, `windows/`, `macos/`, `linux/`, однако основными настроенными платформами являются Android и iOS (у голосовых плагинов нет нативной реализации для Linux, а в `macos/Runner/Info.plist` ещё не добавлены описания разрешений микрофона и речи).

### Структура проекта

```text
Canteen-online/
├── android/                  # Конфигурация Android (RECORD_AUDIO, RecognitionService)
├── ios/                      # Конфигурация iOS (описания доступа к микрофону и речи)
├── assets/
│   └── logo.png              # Логотип в верхней панели приложения
├── lib/
│   ├── main.dart             # Точка входа (SmartCanteenApp), тема, textScaleNotifier
│   ├── bootstrap_page.dart   # Анимированный сплэш-экран (2.5 с, отменяемый Timer)
│   ├── login_page.dart       # Упрощённый экран входа одной кнопкой для MVP
│   ├── main_navigation.dart  # Нижняя навигация на IndexedStack (Меню / Корзина)
│   ├── home_page.dart        # Карусель, категории, популярное, смайлы, голосовой заказ
│   ├── home_types_page.dart  # Сетка блюд выбранной категории
│   ├── details_page.dart     # Карточка блюда, аллергены, состав, авто-озвучка TTS
│   ├── cart_page.dart        # Корзина с количеством (+/-), слот времени, QR SuccessScreen
│   ├── inclusive_widgets.dart# Общий InclusiveAppBar (логотип, TTS, кнопки A-/A+)
│   └── app_state.dart        # Модели Dish и CartItem, логика корзины, 12 блюд
├── test/
│   └── widget_test.dart      # 16 unit-тестов (Dish, CartItem, меню, операции корзины)
├── analysis_options.yaml     # Настройки flutter_lints
├── pubspec.yaml              # Метаданные и зависимости (пакет smart_canteen)
└── pubspec.lock              # Зафиксированные версии зависимостей и SDK
```

### Тестирование и анализ кода

В `test/widget_test.dart` реализовано **16 unit-тестов**:
- создание моделей `Dish` и `CartItem` и значения по умолчанию;
- целостность списка `allDishes` (непустой, уникальные `id`, 4 валидные категории, положительные цены);
- операции корзины (`addToCart`, увеличение количества, `removeFromCart` и удаление при `quantity == 1`, `removeCartItemAt`, `clearCart`, расчёт итоговой суммы).

*(Widget- и integration-тесты пользовательских сценариев запланированы.)*

---

## Быстрый старт

### Требования

- **Flutter SDK** `3.24.0+` (рекомендуется `3.35.3` stable — совпадает с `pubspec.lock`).
- **Dart SDK** `3.9.0+` (входит в состав Flutter `3.35.3`; в `pubspec.yaml` указано `>=3.2.0 <4.0.0`).
- **Android Studio / Xcode** и эмулятор либо физический смартфон.
- Для проверки голосового ввода (`speech_to_text`) и озвучки (`flutter_tts`) рекомендуется **реальное устройство** с микрофоном и установленным русским языковым пакетом.
- **Файлы `.env` и API-ключи не требуются** для запуска текущего MVP.

### Установка и запуск

```bash
# 1. Клонирование репозитория
git clone https://github.com/ShadowNoYami/Canteen-online.git
cd Canteen-online

# 2. Установка зависимостей
flutter pub get

# 3. Статический анализ кода
flutter analyze

# 4. Запуск unit-тестов
flutter test

# 5. Запуск приложения на подключённом устройстве или эмуляторе
flutter run
```

> **Примечание перед релизом:** в шаблонных конфигах пока сохранены временные идентификаторы `com.example.task_1` (`android/app/build.gradle.kts`) и `task_1` (`ios/Runner/Info.plist`, ключ `CFBundleName`), а релизная сборка Android использует debug-подпись. Перед публикацией в Google Play и App Store их нужно заменить на боевые.

---

## Целевая аудитория, бизнес-модель и бюджет

### Целевая аудитория

| Сегмент | Ценность | Стоимость |
| :--- | :--- | :--- |
| **Школьники и студенты** | Экономия времени на переменах, контроль аллергенов, заказ без барьеров (голос, `A+/A-`, озвучка). | **Бесплатно** |
| **Учебные заведения и операторы питания** | Цифровизация потоков в столовой, снижение нагрузки на персонал (простой интерфейс без долгого обучения), прозрачная отчётность, рост доверия родителей. | **B2B-подписка** |

### Монетизация

- **Для пользователей:** полностью бесплатно.
- **Основная модель (B2B):** подписка учебных заведений за использование платформы.
- **Перспективные каналы:** небольшая комиссия с заказов и партнёрства с поставщиками здорового питания.

### Оценка бюджета внедрения и запуска: `100 000 – 300 000 KZT`

Статьи расходов:
1. Доработка MVP (серверная часть, реальные QR-коды, эквайринг).
2. Аренда и настройка серверов.
3. Публикация в Google Play и App Store.
4. QR-навигация в столовой и информирование учащихся.
5. Техподдержка на этапе пилотного старта.

### Масштабируемость

Единая кодовая база Flutter снижает затраты на поддержку Android и iOS. После успешного пилота решение масштабируется от одной столовой до городской и региональной сети учебных заведений, а встроенные модули доступности (`InclusiveAppBar`, голосовой заказ, `A+/A-`, TTS) можно переиспользовать в других детских и образовательных сервисах.

---

## Дорожная карта (Roadmap)

### Выполнено в прототипе MVP
- [x] Кроссплатформенное Flutter-приложение (`smart_canteen` / **Canteen Online**) для Android и iOS
- [x] Сплэш-экран, быстрый вход, просмотр категорий, популярного меню и 12 блюд (в `₸`)
- [x] Прозрачный состав блюд и контрастные предупреждения об аллергенах
- [x] Встроенное масштабирование шрифта `A-` / `A+` (`0.8x`–`1.6x`)
- [x] Встроенная озвучка (`ru-RU`) и автоматическое зачитывание карточки блюда и аллергенов
- [x] Голосовой заказ и навигация по категориям (`speech_to_text`, разрешения Android и iOS)
- [x] Эмоциональная обратная связь через смайлы (`SnackBar`-подтверждение)
- [x] Корзина `CartItem` с количеством `+`/`-`, выбором перемены и `IndexedStack` для сохранения состояния
- [x] Автоматические unit-тесты (16 unit-тестов в `test/widget_test.dart`)

### Следующие этапы
- [ ] **Этап 1 — Полировка MVP:** локальное сохранение корзины и настроек доступности, кэширование/локальные фото для офлайн-режима, замена идентификаторов `com.example.task_1`, widget-тесты, динамическая генерация QR-кодов и подключение оплаты, локализация `kk-KZ` / `en-US`, аудит по ГОСТ Р 52872-2019 / WCAG 2.1.
- [ ] **Этап 2 — Пилотный запуск:** внедрение бэкенда и сканера QR на раздаче в одном учебном заведении, сбор аналитики по заказам и смайл-отзывам, замер сокращения очередей и выдачи за ~5 секунд.
- [ ] **Этап 3 — Интеграция с инфраструктурой:** подключение электронных пропусков и систем «Умная школа», роли пользователей (ученик, родитель, персонал, админ), персональные фильтры аллергенов.
- [ ] **Этап 4 — Масштабирование:** расширение базы блюд и партнёрств с поставщиками здорового питания, выход от одной школы к городской/региональной сети, переиспользование модулей доступности в других детских сервисах.

---

## Автор и академический контекст

- **Автор / Разработчик:** Гафуров Рассул Сухрабович (Rassul Gafurov, GitHub: [@ShadowNoYami](https://github.com/ShadowNoYami))
- **Учебное заведение:** Жамбылский политехнический высший колледж (г. Тараз, Казахстан)
- **Специальность:** Разработка программного обеспечения
- **Научный руководитель:** Иманалиева Аида Сабетбаевна
- **Репозиторий:** [github.com/ShadowNoYami/Canteen-online](https://github.com/ShadowNoYami/Canteen-online)

*Файл лицензии `LICENSE` в репозитории на данный момент отсутствует.*
