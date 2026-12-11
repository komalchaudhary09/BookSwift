
import 'package:material_ui/material_ui.dart';
import 'package:book_swift/pages/registration_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isPasswordVisible = false;

  final TextEditingController phoneController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  // Navigate to Registration Page
  void goToRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RegistrationPage(),
      ),
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              height: 42,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              color: Colors.white,
              child: Row(
                children: [
                  Image.asset(
                    'assets/icons/paper_plane.png',
                    height: 25,
                    width: 25,
                  ),

                  const SizedBox(width: 7),

                  const Text(
                    'BookSwift',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF087F55),
                    ),
                  ),

                  const Spacer(),

                  Image.asset(
                    'assets/icons/customer_service.png',
                    height: 25,
                    width: 25,
                  ),
                ],
              ),
            ),

            // Login Screen
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      // Background Gradient
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFF65C5F5),
                              Color(0xFFD5F0F5),
                              Color(0xFFB8D6CC),
                            ],
                          ),
                        ),
                      ),

                      // Background Image
                      Image.asset(
                        'assets/images/background.png',
                        fit: BoxFit.cover,
                      ),

                      // Welcome Heading
                      const Positioned(
                        top: 25,
                        left: 16,
                        child: Text(
                          'Welcome Back\nTo BookSwift',
                          style: TextStyle(
                            fontSize: 22,
                            height: 1.15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF075C48),
                          ),
                        ),
                      ),

                      // Login Container
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: constraints.maxHeight * 0.57,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 35,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB9D0C8)
                                .withValues(alpha: 0.85),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(22),
                              topRight: Radius.circular(22),
                            ),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                          ),

                          child: Column(
                            children: [
                              // Login Title
                              const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF087F55),
                                ),
                              ),

                              const SizedBox(height: 10),

                              // Create Account
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    'New to BookSwift? ',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF42675D),
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: goToRegistration,
                                    child: const Text(
                                      'Create an account',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF075C48),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),

                              // Phone Number Field
                              TextField(
                                controller: phoneController,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  hintText: 'phone-number',
                                  hintStyle: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF67968A),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.call_outlined,
                                    size: 17,
                                    color: Color(0xFF087F55),
                                  ),
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF278B70),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF087F55),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Password Field
                              TextField(
                                controller: passwordController,
                                obscureText: !isPasswordVisible,
                                decoration: InputDecoration(
                                  hintText: 'password',
                                  hintStyle: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF67968A),
                                  ),
                                  prefixIcon: const Icon(
                                    Icons.key_outlined,
                                    size: 17,
                                    color: Color(0xFF087F55),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isPasswordVisible =
                                            !isPasswordVisible;
                                      });
                                    },
                                    icon: Icon(
                                      isPasswordVisible
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 17,
                                      color: const Color(0xFF087F55),
                                    ),
                                  ),
                                  contentPadding:
                                      const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF278B70),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(10),
                                    borderSide: const BorderSide(
                                      color: Color(0xFF087F55),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 30),

                              // Login Button
                              SizedBox(
                                width: double.infinity,
                                height: 43,
                                child: ElevatedButton(
                                  onPressed: goToRegistration,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color(0xFF087F55),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(25),
                                    ),
                                  ),
                                  child: const Text(
                                    'Login',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 8),

                              // Forgot Password
                              Align(
                                alignment: Alignment.centerRight,
                                child: GestureDetector(
                                  onTap: () {
                                    // Forgot password navigation
                                  },
                                  child: const Text(
                                    'Forgot password?',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Color(0xFF42675D),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
