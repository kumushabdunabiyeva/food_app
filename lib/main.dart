import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:examen_food_app/cubit/Home_cubit.dart';
import 'package:examen_food_app/screens/Onboarding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


// * Data json -> rootBundle.loadString
// ! flutter_gen -> assets auto generate (path)
// ! dev_dependency -> build_runner & flutter_gen_runner
// ! dart run build_runner build

// ? State managment -> Cubit -> State (loading, error , success)
// * Authentifacation -> cache (get_storage) user_name, password
// * Log in -> Register
// * agar cache user_name ? Home : Log in
// * Connectivyt_plus -> inter tekshirish

// ! Auth -> Home Profile Search (Logic)

// * Home -> Loading | error/success

void main() async {

  runApp(
    MultiBlocProvider(
      providers: [
      
        BlocProvider(create: (context) => HomeCubit()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  bool isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();
    Connectivity().onConnectivityChanged.listen((status) {
      if (status.contains(ConnectivityResult.none)) {
        showModalBottomSheet(
          context: _navigatorKey.currentContext!,
          builder: (context) {
            isBottomSheetOpen = true;
            return Container(
              color: Colors.white,
              height: 500,
              width: double.infinity,
              child: Center(child: Text('No internet')),
            );
          },
        );
      } else {
        if (isBottomSheetOpen == true) {
          Navigator.pop(_navigatorKey.currentContext!);
          isBottomSheetOpen = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
    home: SplashScreen(),
      navigatorKey: _navigatorKey,
    );
  }
}
