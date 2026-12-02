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

![Phase 1](<img width="1658" height="889" alt="phase1" src="https://github.com/user-attachments/assets/1e6daa16-9a6e-4a2e-bd97-3598a105a7d9" />
)

### Phase 2: Assets & Image Rendering
Configuring `pubspec.yaml` assets and rendering local and network images inside the layout.

![Phase 2](<img width="1278" height="889" alt="phase2" src="https://github.com/user-attachments/assets/ff7c0c3d-3dcd-403a-a166-f5d81abe8224" />
)

### Phase 3: Home View & Product Catalog
Building the main shopping screen with product search, product grid/cards, and bottom navigation (`Home`, `Profile`, `Settings`).

![Phase 3](<img width="1282" height="882" alt="phase3" src="https://github.com/user-attachments/assets/aacd6432-2d71-442f-a853-cac09575d088" />
)

### Phase 4: Sign Up Form & Validation
Implementing input fields (`Full Name`, `Email`, `Password`, `Confirm Password`) with visibility toggles and validation.

![Phase 4](<img width="1287" height="885" alt="phase4" src="https://github.com/user-attachments/assets/55398957-6704-47ec-a4d3-4c34c9e426a6" />
)

### Phase 5: Account Creation Confirmation Dialog
Displaying an alert dialog (`Account created successfully`) upon valid form submission.

![Phase 5](<img width="1290" height="892" alt="phase5" src="https://github.com/user-attachments/assets/3e2598cc-3860-4940-8cdf-d5dc536a50e7" />
)

### Phase 6: Bilingual Localization (`RTL` / `LTR`)
Switching seamlessly between English (`LTR`) and Arabic (`RTL`) with dynamic layout mirroring.

![Phase 6](<img width="1281" height="876" alt="phase6" src="https://github.com/user-attachments/assets/1e96402b-1f84-4c5a-a2c5-95c1639266ea" />
)

## Author

**Abdelrahman Hesham Ibrahim**  
GitHub: [@abdelrahmanhesham2005-cpu](https://github.com/abdelrahmanhesham2005-cpu)
