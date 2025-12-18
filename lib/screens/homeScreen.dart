import 'package:examen_food_app/cubit/Home_cubit.dart';
import 'package:examen_food_app/cubit/Home_state.dart';
import 'package:examen_food_app/screens/DetailScreen.dart';
import 'package:examen_food_app/screens/Onboarding.dart';
import 'package:examen_food_app/screens/OrderScreen.dart';
import 'package:examen_food_app/screens/ProfileScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deliver to:',
              style: GoogleFonts.poppins(
                color: Color.fromARGB(255, 11, 11, 11),
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '08776 Serenity Ports, New York',
                  style: GoogleFonts.poppins(
                    color: Color.fromARGB(255, 11, 11, 11),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  width: 10,
                  height: 10,
                  child: Icon(Icons.chevron_left,color: Colors.grey,)
                ),
              ],
            ),
          ],
        ),
        actions: [Image.asset('assets/images/actions.png')],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeSuccessState) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  Container(
                    width: 349,
                    height: 61,
                    decoration: BoxDecoration(
                     color: Color.fromARGB(255, 244, 244, 245),borderRadius: BorderRadius.circular(20)
                    ),
                    child: Row(children: [SizedBox(width: 20,),Icon(CupertinoIcons.search,color: Colors.grey,),SizedBox(width: 20,),Text('Search for a vendor or product',style: GoogleFonts.poppins(color: Colors.black)),Spacer()],),
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Popular Restaurants",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "view all",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: state.restaurants.resturants.length,
                    itemBuilder: (context, index) {
                      final r = state.restaurants.resturants[index];
                      return Center(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailScreen(resturant: r),
                                  ),
                                );
                              },
                              child: Container(
                                height: 230,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  image: DecorationImage(
                                    image: NetworkImage(r.image),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              r.name,
                              style: GoogleFonts.poppins(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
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
                                Spacer(),
                                Icon(Icons.location_on, color: Colors.grey),
                                Text(
                                  '2km away',
                                  style: GoogleFonts.poppins(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          } else if (state is HomeLoadingState) {
            return Center(child: CupertinoActivityIndicator());
          } else {
            return SizedBox();
          }
        },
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
