# Flutter Shopping Application

A cross-platform Flutter shopping application featuring localized onboarding (`RTL`/`LTR`), product search and filtering, hot offers, dynamic profile management with live order count synchronization, and application settings.

---

## Features

- **Onboarding Screen (`OnBoardingScreen`):** Interactive slides with page indicators, skip option, and instant language switching.
- **Sign Up & Login Screens (`SignUpPage` / `LoginScreen`):** User registration and sign-in flows with form validation and confirmation dialogs.
- **Shopping Screen (`ShoppingScreen`):**
  - Live product search and filtered catalog (`ProductSection` & `ProductCard`).
  - Add-to-cart action with `SnackBar` confirmation and real-time `ordersCount` updates.
  - Hot offers list and offer details view.
  - Navigation across `Home`, `Profile`, and `Settings` tabs.
- **Dynamic Profile (`Profile`):** View and edit user details (`name`, `email`, `city`) and track `ordersCount` dynamically.
- **Settings (`Setting`):** Toggle push notifications, switch language (`en` / `ar`), view app info, and log out.
- **Localization (`App_lang.dart`):** JSON-based localization (`assets/lang/en-US.json` and `assets/lang/ar-EG.json`) via `tr()` with dynamic `RTL` and `LTR` directionality.

---

## Flutter CLI Commands Used

Run the following commands from the project root directory:

```bash
# Create the Flutter project
flutter create first_flutter_project
cd first_flutter_project

# Check Flutter & Dart SDK versions
flutter --version

# Install dependencies & assets
flutter pub get

# Run the application
flutter run -d edge
# Or on Chrome:
flutter run -d chrome

## Project Phases & Screenshots

### Phase 1: Project Creation & Flutter CLI Setup
Creating the project structure via `flutter create first_flutter_project`, verifying `flutter --version`, and opening the workspace in VS Code (`code .`).

![Phase 1](screenshots/phase1.png)

### Phase 2: Assets & Image Rendering
Configuring `pubspec.yaml` assets and rendering local and network images inside the layout.

![Phase 2](screenshots/phase2.jpg)

### Phase 3: Home View & Product Catalog
Building the main shopping screen with product search, product grid/cards, and bottom navigation (`Home`, `Profile`, `Settings`).

![Phase 3](screenshots/phase3.jpg)

### Phase 4: Sign Up Form & Validation
Implementing input fields (`Full Name`, `Email`, `Password`, `Confirm Password`) with visibility toggles and validation.

![Phase 4](screenshots/phase4.jpg)

### Phase 5: Account Creation Confirmation Dialog
Displaying an alert dialog (`Account created successfully`) upon valid form submission.

![Phase 5](screenshots/phase5.png)

### Phase 6: Bilingual Localization (`RTL` / `LTR`)
Switching seamlessly between English (`LTR`) and Arabic (`RTL`) with dynamic layout mirroring.

![Phase 6](screenshots/phase6.jpg)

## Author

**Abdelrahman Hesham Ibrahim**  
GitHub: [@abdelrahmanhesham2005-cpu](https://github.com/abdelrahmanhesham2005-cpu)
