import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meditation_app/core/navigation/router/app_router.gr.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meditation_app/presentation/features/authentication/provider/auth_provider.dart';
@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> login() async {
    try {
      final loginUseCase = ref.read(loginUseCaseProvider);
      final user = await loginUseCase(
        emailController.text,
        passwordController.text,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("email", user.email);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login successful!")));

      
      context.router.replace(
        WelcomeRoute(name: user.name ?? user.email.split("@")[0]),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> googleLogin() async {
    final googleLoginUseCase = ref.read(googleLoginUseCaseProvider);
    final user = await googleLoginUseCase();

    if (user != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("email", user.email);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Google login successful: ${user.name}")),
      );

      
      context.router.replace(WelcomeRoute(name: user.name ?? "User"));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Google login cancelled")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "Welcome Back!",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 300,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(117, 131, 202, 1),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/images/facebook_icon.png"),
                      const SizedBox(width: 20),
                      Text(
                        "CONTINUE WITH FACEBOOK",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 300,
                child: ElevatedButton(
                  onPressed: googleLogin,
                  child: Row(
                    children: [
                      Image.asset("assets/images/google_icon.png"),
                      const SizedBox(width: 20),
                      Text(
                        "CONTINUE WITH GOOGLE",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                "OR LOG IN WITH EMAIL",
                style: GoogleFonts.poppins(
                  color: const Color.fromRGBO(161, 164, 178, 1),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(15),
                child: TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    hintText: "Email address",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 300,
                child: ElevatedButton(
                  onPressed: login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(142, 151, 253, 1),
                  ),
                  child: Text(
                    "LOG IN",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "FORGOT PASSWORD?",
                style: GoogleFonts.poppins(fontSize: 14),
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "DON'T HAVE AN ACCOUNT?",
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  TextButton(
                    onPressed: () {
                      context.router.push(const SignupRoute());
                    },
                    child: const Text("SIGN UP"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
