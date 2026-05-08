<div align="center">

# 📦 iCargo — Flutter MVP

**Cross-platform logistics & parcel tracking app**

Built with Flutter · Material Design 3 · Clean Architecture

[![Flutter](https://img.shields.io/badge/Flutter-3.41-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Windows-blueviolet)]()

</div>

---

## 🚀 Overview

A **Minimum Viable Product** for a cargo delivery tracking application.
The app provides an intuitive interface for users to monitor shipments
from a warehouse in China through customs and all the way to local pickup points.

This MVP demonstrates a production-ready UI layer with a component-based
architecture, ready to be connected to a real backend.

---

## ✨ Features

| Screen | Description |
|--------|-------------|
| **🏠 Home** | Welcome dashboard with promo banner, delivery info cards, service grid, order status summary, and social media links |
| **📋 Orders** | Full order lifecycle view with 7 status stages — from *Pending* to *Delivered*, each with item count badges |
| **💬 Chat** | Support chat placeholder (coming soon) |
| **👤 Profile** | User profile placeholder (coming soon) |

### UI Highlights

- 🎨 Custom **brand color system** (`AppColors`) with blue accent palette
- 🌈 **Gradient promo banner** with glow circle decorations
- 📐 Reusable **widget library** — 7 custom components
- 🧭 **Bottom navigation** with 4 tabs and `IndexedStack` for state preservation
- 📱 Fully **responsive** — works on mobile, tablet, web, and desktop

---

## 🏗️ Architecture

```
lib/
├── main.dart                    # App entry point
├── theme/
│   └── app_theme.dart           # Colors, gradients & ThemeData
├── screens/
│   ├── home_shell.dart          # Bottom nav shell with IndexedStack
│   ├── home_screen.dart         # Main dashboard
│   ├── orders_screen.dart       # Order status list
│   └── placeholder_screen.dart  # Reusable "coming soon" screen
└── widgets/
    ├── brand_logo.dart          # Styled "iCargo" logo (RichText)
    ├── promo_banner.dart        # Gradient banner with CTA button
    ├── info_pill_card.dart      # Delivery/pricing info pills
    ├── service_tile.dart        # Service grid tiles
    ├── section_title.dart       # Section headers
    ├── status_summary_card.dart # Order count summary cards
    └── socials_row.dart         # Social media icon row
```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter 3.41** | Cross-platform UI framework |
| **Dart 3.11** | Programming language |
| **Material Design 3** | Design system (`useMaterial3: true`) |
| **ColorScheme.fromSeed** | Dynamic theming |

> **Zero external dependencies** — the app uses only Flutter SDK and Cupertino Icons.

---

## ⚡ Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) >= 3.11
- A connected device, emulator, or Chrome browser

### Run the App

```bash
# Clone the repository
git clone https://github.com/Ota272/ICargo-flutter-MVP.git
cd ICargo-flutter-MVP

# Install dependencies
flutter pub get

# Run on your preferred platform
flutter run              # default device
flutter run -d chrome    # web
flutter run -d windows   # desktop
```

---

## 📸 Screens

> Screenshots will be added here as the app progresses.

| Home | Orders |
|------|--------|
| Dashboard with promo, services, order summary | Order lifecycle with status badges |

---

## 🗺️ Roadmap

- [ ] Backend API integration
- [ ] User authentication (login / registration)
- [ ] Real-time order tracking with push notifications
- [ ] In-app support chat
- [ ] User profile & settings
- [ ] Shipment cost calculator
- [ ] Multi-language support (KZ, EN, RU)
- [ ] Dark mode

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<br>
<br>

<div align="center">

# 📦 iCargo — Flutter MVP

**Кроссплатформенное приложение для логистики и отслеживания посылок**

</div>

---

## 🚀 Описание

**Minimum Viable Product** — приложение для отслеживания доставки грузов.
Пользователь может следить за посылками от склада в Китае, через таможню
и до пункта выдачи.

Этот MVP демонстрирует готовый UI-слой с компонентной архитектурой,
готовый к подключению реального бэкенда.

---

## ✨ Функционал

| Экран | Описание |
|-------|----------|
| **🏠 Главная** | Дашборд с промо-баннером, карточки доставки, сетка сервисов, сводка заказов, соцсети |
| **📋 Заказы** | Полный жизненный цикл заказа с 7 статусами — от *Ожидания* до *Получен* |
| **💬 Чат** | Чат с поддержкой (в разработке) |
| **👤 Профиль** | Профиль пользователя (в разработке) |

### Особенности UI

- 🎨 Кастомная **система цветов** (`AppColors`) с синим акцентом
- 🌈 **Градиентный промо-баннер** с декоративными свечениями
- 📐 Библиотека **переиспользуемых виджетов** — 7 компонентов
- 🧭 **Нижняя навигация** с 4 вкладками и `IndexedStack` для сохранения состояния
- 📱 Полностью **адаптивный** — мобильные, планшеты, веб, десктоп

---

## 🏗️ Архитектура

```
lib/
├── main.dart                    # Точка входа
├── theme/
│   └── app_theme.dart           # Цвета, градиенты, ThemeData
├── screens/
│   ├── home_shell.dart          # Оболочка с нижней навигацией
│   ├── home_screen.dart         # Главный экран
│   ├── orders_screen.dart       # Список заказов по статусам
│   └── placeholder_screen.dart  # Заглушка "в разработке"
└── widgets/
    ├── brand_logo.dart          # Логотип «iCargo»
    ├── promo_banner.dart        # Градиентный баннер с кнопкой
    ├── info_pill_card.dart      # Карточки-пилюли (доставка/цена)
    ├── service_tile.dart        # Плитки сервисов
    ├── section_title.dart       # Заголовки секций
    ├── status_summary_card.dart # Карточки сводки заказов
    └── socials_row.dart         # Ряд иконок соцсетей
```

---

## ⚡ Быстрый старт

### Требования

- [Flutter SDK](https://docs.flutter.dev/get-started/install) >= 3.11
- Подключённое устройство, эмулятор или браузер Chrome

### Запуск

```bash
# Клонировать репозиторий
git clone https://github.com/Ota272/ICargo-flutter-MVP.git
cd ICargo-flutter-MVP

# Установить зависимости
flutter pub get

# Запустить
flutter run              # устройство по умолчанию
flutter run -d chrome    # веб
flutter run -d windows   # десктоп
```

---

## 🗺️ Планы развития

- [ ] Интеграция с бэкенд API
- [ ] Авторизация (вход / регистрация)
- [ ] Отслеживание заказов в реальном времени с push-уведомлениями
- [ ] Чат с поддержкой
- [ ] Профиль и настройки пользователя
- [ ] Калькулятор стоимости доставки
- [ ] Мультиязычность (KZ, EN, RU)
- [ ] Тёмная тема
