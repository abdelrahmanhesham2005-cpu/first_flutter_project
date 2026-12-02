# First Flutter Project

A Flutter shopping application built with responsive layout support, real-time localization (`tr()` and `currentLang`), interactive product cards, clickable hot offers, and navigation across Home, Profile, and Settings views.

## Features

- **Product Browsing & Search:** Displays product cards (`ProductCard`) with live search filtering and dedicated product detail views showing key-value specifications (`List>`  dynamic list items) with fallback handling when no extra details are provided.
- **Hot Offers Section:** Renders promotional offers on the Home tab using `ListView.builder` and opens an offer details screen on tap.
- **Multi-Tab Navigation:** Uses `IndexedStack` with a `BottomNavigationBar` to switch between **Home**, **Profile**, and **Settings** while preserving tab state.
- **Localization & RTL/LTR Support:** Dynamically switches text and layout direction (`TextDirection.rtl` / `TextDirection.ltr`) based on the active language (`currentLang`).
- **Drawer & Logout Navigation:** Includes a navigation drawer and logout handling from Settings.

## Project Structure (`lib/`)

- `main.dart` — Application entry point and root widget configuration.
- `shoppingscreen.dart` — Main shopping screen featuring search, product section, hot offers list, app bar language toggle, navigation drawer, and bottom navigation bar.
- `productcard.dart` — Reusable product card widget and detail view with safe asset fallback handling.
- `app_lang.dart` — Language state (`currentLang`), translation helper (`tr()`), and language switcher widget.

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/abdelrahmanhesham2005-cpu/first_flutter_project.git](https://github.com/abdelrahmanhesham2005-cpu/first_flutter_project.git)
   cd first_flutter_project
