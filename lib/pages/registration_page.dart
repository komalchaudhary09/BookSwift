
import 'package:material_ui/material_ui.dart';
import 'dashboard_page.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  String selectedRole = "Customer";

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  

  Widget buildTextField({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    bool isConfirmPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      height: 29,
      margin: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: isPassword
            ? obscurePassword
            : isConfirmPassword
                ? obscureConfirmPassword
                : false,
        style: const TextStyle(
          color: Color(0xFF16835F),
          fontSize: 11,
        ),
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF479B80),
            fontSize: 11,
          ),
          prefixIcon: Icon(
            icon,
            size: 14,
            color: const Color(0xFF16835F),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 28,
          ),
          suffixIcon: isPassword || isConfirmPassword
              ? IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 30,
                    minHeight: 28,
                  ),
                  icon: Icon(
                    (isPassword
                            ? obscurePassword
                            : obscureConfirmPassword)
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 14,
                    color: const Color(0xFF16835F),
                  ),
                  onPressed: () {
                    setState(() {
                      if (isPassword) {
                        obscurePassword = !obscurePassword;
                      } else {
                        obscureConfirmPassword =
                            !obscureConfirmPassword;
                      }
                    });
                  },
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Color(0xFF16835F),
              width: 0.8,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Color(0xFF087F5B),
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }



  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }


  void registerUser() {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      showMessage("Please fill all the fields");
      return;
    }

    if (!RegExp(
      r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(emailController.text.trim())) {
      showMessage("Please enter a valid email address");
      return;
    }

    if (passwordController.text.length < 6) {
      showMessage("Password must contain at least 6 characters");
      return;
    }

    if (passwordController.text !=
        confirmPasswordController.text) {
      showMessage("Passwords do not match!");
      return;
    }

    // Navigate to Dashboard (No backend)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
      ),
    );
  }


  Widget buildRoleOption(String role) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: role,
          activeColor: const Color(0xFF087F5B),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        Text(
          role,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF16835F),
          ),
        ),
      ],
    );
  }

  

  Widget registrationForm() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(35, 20, 35, 22),
      decoration: BoxDecoration(
        color: const Color(0xFFB5CEC5).withValues(alpha: 0.90),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(23),
          bottom: Radius.circular(23),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Registration",
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: Color(0xFF087F5B),
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            "Already have an account?",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF164C3C),
            ),
          ),

          const SizedBox(height: 19),

          buildTextField(
            hint: "full name",
            icon: Icons.person_outline,
            controller: nameController,
          ),

          buildTextField(
            hint: "phone-number",
            icon: Icons.phone_outlined,
            controller: phoneController,
            keyboardType: TextInputType.phone,
          ),

          buildTextField(
            hint: "e-mail",
            icon: Icons.email_outlined,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),

          buildTextField(
            hint: "password",
            icon: Icons.key_outlined,
            controller: passwordController,
            isPassword: true,
          ),

          buildTextField(
            hint: "confirm password",
            icon: Icons.key_outlined,
            controller: confirmPasswordController,
            isConfirmPassword: true,
          ),

          // Role selection
          RadioGroup<String>(
            groupValue: selectedRole,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedRole = value;
                });
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildRoleOption("Customer"),
                buildRoleOption("Travel Operator"),
              ],
            ),
          ),

          const SizedBox(height: 17),

          // Registration button
          SizedBox(
            width: double.infinity,
            height: 28,
            child: ElevatedButton(
              onPressed: registerUser,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF07845D),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text(
                "Registration",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.cover,
            ),
          ),

          // Background overlay
          Positioned.fill(
            child: Container(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top navigation bar
                Container(
                  height: 30,
                  width: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/icons/paper_plane.png",
                            height: 19,
                            width: 19,
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            "BookSwift",
                            style: TextStyle(
                              color: Color(0xFF087F5B),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Image.asset(
                        "assets/icons/customer_service.png",
                        height: 19,
                        width: 19,
                      ),
                    ],
                  ),
                ),

                // Main screen
                Expanded(
                  child: Column(
                    children: [
                      // Welcome text
                      const Padding(
                        padding: EdgeInsets.only(
                          left: 11,
                          top: 14,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Welcome To\nBookSwift",
                            style: TextStyle(
                              color: Color(0xFF155C48),
                              fontSize: 21,
                              height: 1.15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Registration form
                      Flexible(
                        child: SingleChildScrollView(
                          reverse: true,
                          child: registrationForm(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
