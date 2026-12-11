
import 'package:material_ui/material_ui.dart';
import 'package:book_swift/pages/login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Your Journey\nStarts Here',
      'description':
          "Whether you're flying across countries or travelling by bus locally, find the perfect ride for every journey.",
      'button': 'Next',
    },
    {
      'title': 'Travel Smart,\nTravel Better',
      'description':
          'Discover affordable tickets, compare prices, and choose travel options that fit your plans and budget.',
      'button': 'Next',
    },
    {
      'title': 'Explore More,\nWorry Less',
      'description':
          'Book flights and buses, explore new places, and make your travel dreams come true.',
      'button': 'Get Started',
    },
  ];

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      setState(() {
        currentPage++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = onboardingData[currentPage];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed Top Header
            Container(
              height: 48,
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/paper_plane.png',
                    height: 27,
                    width: 27,
                  ),

                  const SizedBox(width: 8),

                  const Text(
                    'BookSwift',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF087F55),
                    ),
                  ),

                  const Spacer(),

                  Image.asset(
                    'assets/icons/customer_service.png',
                    height: 28,
                    width: 28,
                  ),
                ],
              ),
            ),

            // Fixed Background with Changing Text
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background Image - Never Changes
                  Image.asset(
                    'assets/images/background.png',
                    fit: BoxFit.cover,
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 45),

                        // Animated Heading
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            final slideAnimation = Tween<Offset>(
                              begin: const Offset(0, 0.15),
                              end: Offset.zero,
                            ).animate(animation);

                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: slideAnimation,
                                child: child,
                              ),
                            );
                          },
                          child: Text(
                            data['title']!,
                            key: ValueKey('title_$currentPage'),
                            style: const TextStyle(
                              fontSize: 36,
                              height: 1.2,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF075C48),
                            ),
                          ),
                        ),

                        const SizedBox(height: 105),

                        // Animated Description
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 600),
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeInCubic,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.12),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: Text(
                            data['description']!,
                            key: ValueKey('description_$currentPage'),
                            style: const TextStyle(
                              fontSize: 29,
                              height: 1.25,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF075C48),
                            ),
                          ),
                        ),

                        const Spacer(),

                        // Animated Button
                        Center(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.72,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: nextPage,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF087F55),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 350),
                                transitionBuilder: (child, animation) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  );
                                },
                                child: Row(
                                  key: ValueKey('button_$currentPage'),
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      data['button']!,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    if (currentPage != 2) ...[
                                      const SizedBox(width: 8),
                                      const Icon(
                                        Icons.arrow_forward,
                                        size: 24,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Animated Page Indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  onboardingData.length,
                  (index) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: currentPage == index ? 25 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: currentPage == index
                            ? const Color(0xFF087F55)
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
