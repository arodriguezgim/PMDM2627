import 'package:alberto_firebase/firebase_options.dart';
import 'package:alberto_firebase/provider/AuthProvider.dart';
import 'package:alberto_firebase/screens/home_screen.dart';
import 'package:alberto_firebase/screens/login_screen.dart';
import 'package:alberto_firebase/screens/register_screen.dart';
import 'package:alberto_firebase/screens/wrapper.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // FIREBASE - ANALYTICS
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  // Me creo un evento con Analytics
  await analytics.logEvent( name: "super_prueba", 
                            parameters: {'timestamp' : DateTime.now().toIso8601String()}
                            );

  // CRASHLYTICS - Forzamos un error para mostrarlo en el panel
  //FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  //FirebaseCrashlytics.instance.crash();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Authprovider(),)
      ],
      child: MaterialApp(
        title: 'Firebase App',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/'      : (context) => Wrapper(),
          '/login' :(context) => LoginScreen(),
          '/home'  :(context) => HomeScreen(),
          '/register':(context) => RegisterScreen()
        },
      ),
    );
  }
}