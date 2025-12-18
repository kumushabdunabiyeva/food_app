import 'package:examen_food_app/screens/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 11),
            Image.asset(
              'assets/images/bochka.png',
              height: 384,
              width: double.infinity,
            ),
            SizedBox(height: 16),
            Text(
              'Food to blow your mind!',
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0XFF101010),
              ),
            ),
            Text(
              'Whether you\'re craving pizza, sushi, or\n something in between, we have got your back.',
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Color(0XFF797D82),
              ),
            ),
            SizedBox(height: 183),
            InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              child: Container(
                width: 349,
                height: 61,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(23),
                  color: Color(0XFFFFA500),
                ),
                child: Center(
                  child: Text(
                    'Get started',
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
