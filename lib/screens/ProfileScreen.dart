import 'package:examen_food_app/screens/Onboarding.dart';
import 'package:examen_food_app/screens/OrderScreen.dart';
import 'package:examen_food_app/screens/homeScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 68),
              Text(
                'Profile',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 32),
              CircleAvatar(
                radius: 90,
                backgroundImage: AssetImage('assets/images/Avatar.png'),
              ),
              SizedBox(height: 19),
              Text(
                'Amelia Cassin',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '102nd St Ports, New York',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Color(0XFF797D82),
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_outlined,
                      color: Color(0XFF797D82),
                    ),
                  ],
                ),
              ),
              Text(
                '458-419-7182',
                style: GoogleFonts.poppins(
                  color: Color(0XFF797D82),
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 49),
              Card(
                child: ListTile(
                  leading: Image.asset(
                    'assets/images/wallet.png',
                    width: 40,
                    height: 40,
                  ),
                  title: Text(
                    'Payment methods',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    '2 cards added',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 39),
              Card(
                child: ListTile(
                  leading: Image.asset(
                    'assets/images/hm.png',
                    width: 40,
                    height: 40,
                  ),
                  title: Text(
                    'Delivery address',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    '102nd St Ports, New York',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 39),
              Card(
                child: ListTile(
                  leading: Image.asset(
                    'assets/images/nas.png',
                    width: 40,
                    height: 40,
                  ),
                  title: Text(
                    'Settings',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    'Notification [FAQ] Contact',
                    style: GoogleFonts.poppins(
                      color: Color(0XFF101010),
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 46),
              SizedBox(width: 300),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.redAccent,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.logout, color: Colors.red),
                ),
              ),
            ],
          ),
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
              child: Image.asset('assets/images/uy.png', width: 20, height: 30),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SplashScreen()),
                );
              },
              child: Image.asset(
                'assets/images/sumka.png',
                width: 20,
                height: 30,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Orderscreen()),
                );
              },
              child: Image.asset(
                'assets/images/document.png',
                width: 20,
                height: 30,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()),
                );
              },
              child: Image.asset(
                'assets/images/Odam.png',
                width: 20,
                height: 30,
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
