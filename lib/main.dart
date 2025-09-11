import 'package:flutter/material.dart';
import 'package:tagxiuser/functions/functions.dart';
import 'package:tagxiuser/functions/notifications.dart';
import 'pages/loadingPage/loadingpage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyDl7sKD3tncpaNvr4DV3-MT8ftGwS2IMec',
      appId: '1:321614606806:android:b2fe0a48a8090e95dcf477',
      messagingSenderId: '321614606806',
      projectId: 'tayer-1a6b5',
      storageBucket: 'tayer-1a6b5.appspot.com',
    ),
  );
  checkInternetConnection();
  initMessaging();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    platform = Theme.of(context).platform;
    return GestureDetector(
      onTap: () {
        //remove keyboard on touching anywhere on the screen.
        FocusScopeNode currentFocus = FocusScope.of(context);

        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: ValueListenableBuilder(
        valueListenable: valueNotifierHome.value,
        builder: (context, value, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'طاير',
            theme: ThemeData(),
            home: const LoadingPage(),
          );
        },
      ),
    );
  }
}
