import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/favorites_provider.dart';
import 'screens/details.dart';
import 'screens/favorites.dart';
import 'screens/home.dart';
import 'screens/meals.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // The recipes work without Firebase too
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Error connecting to Firebase: $e');
  }
  runApp(const MyApp());
  NotificationService().init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider()..loadFavorites(),
          lazy: false,
        ),
      ],
      child: MaterialApp(
        title: 'Recipes App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          scaffoldBackgroundColor: Colors.white,
        ),
        initialRoute: "/",
        routes: {
          "/": (context) => const MyHomePage(title: 'Recipes App'),
          "/meals": (context) => MealsPage(
            category: ModalRoute.of(context)!.settings.arguments as String,
          ),
          "/favorites": (context) => const FavoritesPage(),
          "/details": (context) => DetailsPage(
            id: ModalRoute.of(context)!.settings.arguments as String?,
          ),
        },
      ),
    );
  }
}
