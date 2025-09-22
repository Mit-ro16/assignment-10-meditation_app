import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meditation_app/core/navigation/router/app_router.gr.dart';

class WelcomeScreen extends StatelessWidget {
  final String name;

  const WelcomeScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(140, 150, 255, 1),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 100),
            Text(
              "Hi, $name Welcome",
              style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w400,
                  color: const Color.fromRGBO(255, 236, 204, 1)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              "to Silent Moon",
              style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w100,
                  color: const Color.fromRGBO(255, 236, 204, 1)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              "Explore the app, find some peace of mind to prepare for meditation.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Color.fromRGBO(235, 234, 236, 1)),
            ),
            const SizedBox(height: 60),
            Image.asset("assets/images/meditation.png"),
            const SizedBox(height: 50),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                onPressed: () {
              
                  context.router.push(const HomeRoute());
                },
                child: Text(
                  "Get Started",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color.fromRGBO(63, 65, 78, 1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
