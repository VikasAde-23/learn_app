// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:learn_app/common/routes/routes.dart';
// import 'package:learn_app/core/size_config/size_config.dart';
// import 'package:learn_app/theme/learn_app_theme.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//         title: 'learnApp',
//       debugShowCheckedModeBanner: false,
//       initialRoute: LearnAppRoutes.initialRoute,
//       routes: LearnAppRoutes.setUpRoutes(context),
//        theme: ThemeData(
//           primarySwatch: Colors.blue,
//           fontFamily: 'Manrope',
//           useMaterial3: false,
//           scaffoldBackgroundColor: backGroundColor,
//           textTheme: buildPriceInTextTheme(),
//           appBarTheme: AppBarTheme(
//             backgroundColor: whiteColor,
//             surfaceTintColor: whiteColor,
//             titleTextStyle: buildPriceInTextTheme().displayLarge,
//           ),
//         ),
//          builder: (context, child) {
//           SizeConfig.init(context);
//           return SafeArea(
//             top: false,
//             // Set to true if you want to avoid the notch area as well
//             bottom: true,
//             // Prevents overlap with the system navigation bar
//             child: child!,
//           );
//         },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:learn_app/common/routes/routes.dart';
import 'package:learn_app/core/size_config/size_config.dart';
import 'package:learn_app/theme/learn_app_theme.dart';
import 'package:learn_app/common/features/service/session_service.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // 1 Initialize the session service
  final sessionService = SessionService();

  // 2 Check if the user is already logged in
  bool isLoggedIn = await sessionService.isLoggedIn();

  // 3 Pass the login status to your app
  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  // Constructor accepts the login state
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'learnApp',
      debugShowCheckedModeBanner: false,

      // 4 Change initialRoute based on login status
      initialRoute: isLoggedIn
          ? LearnAppRoutes.resultScreen
          : LearnAppRoutes.initialRoute,

      routes: LearnAppRoutes.setUpRoutes(context),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Manrope',
        useMaterial3: false,
        scaffoldBackgroundColor: backGroundColor,
        textTheme: buildPriceInTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: whiteColor,
          surfaceTintColor: whiteColor,
          titleTextStyle: buildPriceInTextTheme().displayLarge,
        ),
      ),
      builder: (context, child) {
        SizeConfig.init(context);
        return SafeArea(top: false, bottom: true, child: child!);
      },
    );
  }
}
