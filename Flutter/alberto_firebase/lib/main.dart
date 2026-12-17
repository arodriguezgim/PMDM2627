import 'package:alberto_firebase/firebase_options.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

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
    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Material App Bar'),
        ),
        body: const Center(
          child: Text('Hello World'),
        ),
      ),
    );
  }
}