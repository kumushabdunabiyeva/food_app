import 'package:examen_food_app/screens/Onboarding.dart';
import 'package:examen_food_app/screens/ProfileScreen.dart';
import 'package:examen_food_app/screens/homeScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Orderscreen extends StatelessWidget {
  const Orderscreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'My Orders',
          style: GoogleFonts.poppins(
            color: Color.fromARGB(255, 11, 11, 11),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
        
            SizedBox(height: 20),
            Image.asset('assets/images/red.png'),
            SizedBox(height: 20),
            Image.asset('assets/images/orange.png'),
            SizedBox(height: 20),
            Image.asset('assets/images/green.png'),
            SizedBox(height: 20),
            Image.asset('assets/images/red.png'),
            SizedBox(height: 20),
          ],
        ),
      ),
    bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              child: Image.asset('assets/images/uy.png',width: 20,height: 30,)
            ),
        label: ''    ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SplashScreen()),
                );
              },
              child:  Image.asset('assets/images/sumka.png',width: 20,height: 30,),
            ),
        label: ''    ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Orderscreen()),
                );
              },
              child: Image.asset('assets/images/document.png',width: 20,height: 30,),
            ),
         label: ''   ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              child: Image.asset('assets/images/Odam.png',width: 20,height: 30,)
            ),
        label: ''  ),
        ],
      ), );
  }
}
