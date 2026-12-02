import 'package:flutter/material.dart';
import 'LoginScreen.dart';
import 'App_lang.dart';

// display a single slide  during onboarding
class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

// Interactive onboarding screen with page indicators and live language switching
class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onLangChanged;
  const OnboardingScreen({super.key, this.onLangChanged});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  final PageController pageController = PageController();

  // Builds three localized onboarding slides based on the active language.
  List<OnboardingItem> Items() {
    return [
      OnboardingItem(
        title: tr("ItemTitle1"),
        description: tr("ItemDesc1"),
        icon: Icons.shopping_bag_outlined,
      ),
      OnboardingItem(
        title: tr("ItemTitle2"),
        description: tr("ItemDesc2"),
        icon: Icons.inventory_2_outlined,
      ),
      OnboardingItem(
        title: tr("ItemTitle3"),
        description: tr("ItemDesc3"),
        icon: Icons.rocket_launch_outlined,
      ),
    ];
  }

// Replaces the onboarding screen with LoginScreen using a fade transition
  void goToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_context, animation, _secondaryAnimation) =>
            LoginScreen(),
        transitionsBuilder: (_context, animation, _secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

// Advances to the next slide or navigates to login on the last slide
  void onNextPressed(int totalItems) {
    if (currentIndex < totalItems - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      goToLogin();
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = Items();
    final bool isLastPage = currentIndex == items.length - 1;
    return Directionality(
      textDirection:
          currentLang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          title: Text(tr("AppTitle")),
          actions: [
            TextButton(
              onPressed: goToLogin,
              child:  Text(tr("skip")),
            ),
            AppLang(
              onChanged: () {
                setState(() {});
                widget.onLangChanged?.call();
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Swipeable onboarding slides.
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: items.length,
                    onPageChanged: (index) {
                      setState(() => currentIndex = index);
                    },
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item.icon, size: 110, color: Colors.blue),
                          const SizedBox(height: 32),
                          Text(
                            item.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            item.description,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Animated page
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(items.length, (index) {
                    final bool active = index == currentIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? Colors.blue : Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),

                // Primary next or get started action button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:() => onNextPressed(items.length),
                    child: Text(isLastPage ? tr('GetStarted') : tr('Next')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
