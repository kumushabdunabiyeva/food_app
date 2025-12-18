import 'package:examen_food_app/model/FoodModel.dart';
import 'package:examen_food_app/screens/Onboarding.dart';
import 'package:examen_food_app/screens/OrderScreen.dart';
import 'package:examen_food_app/screens/ProfileScreen.dart';
import 'package:examen_food_app/screens/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.resturant});

  final Resturant resturant;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leadingWidth: 100,
        backgroundColor: Colors.white.withAlpha(1),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: CircleAvatar(
            backgroundColor: Colors.white.withAlpha(150),
            child: Center(child: Icon(Icons.chevron_left,color: Colors.black,)),
          ),
        ),
      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Image.network(
              resturant.image,
              height: 254,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 30),
        
            Row(
              children: [
                Text(
                  resturant.name,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 220),
                Text('20-30 mins delivery'),
              ],
            ),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 200),
                Icon(
                  Icons.location_on,
                  color: const Color.fromARGB(255, 125, 125, 124),
                ),
                Text(
                  '2km away',
                  style: GoogleFonts.poppins(
                    color: Color.fromARGB(255, 125, 125, 124),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: resturant.menu.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsetsGeometry.only(right: 8),
                    child: Chip(label: Text(resturant.menu[index].name)),
                  );
                },
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              itemCount: resturant.menu.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: Image.network(
                      resturant.menu[index].image,
                      width: 115,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    title: Text(resturant.menu[index].name),
                    subtitle: Text(resturant.description),
                    trailing: Text(resturant.menu[index].price),
                  ),
                );
              },
            ),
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
