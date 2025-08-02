// ## chat Applications
// import 'package:authentication/chat_applications/models/FirebaseHelper.dart';
// import 'package:authentication/chat_applications/models/UserModel.dart';
// import 'package:authentication/chat_applications/pages/CompleteProfile.dart';
// import 'package:authentication/chat_applications/pages/HomePage.dart';
// import 'package:authentication/chat_applications/pages/LoginPage.dart';
// import 'package:authentication/chat_applications/pages/SignUpPage.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:uuid/uuid.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// var uuid = Uuid();
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//
//   User? currentUser = FirebaseAuth.instance.currentUser;
//   if (currentUser != null) {
//     // Logged In
//     UserModel? thisUserModel = await FirebaseHelper.getUserModelById(
//       currentUser.uid,
//     );
//     if (thisUserModel != null) {
//       runApp(
//         MyAppLoggedIn(userModel: thisUserModel, firebaseUser: currentUser),
//       );
//     } else {
//       runApp(MyApp());
//     }
//   } else {
//     // Not logged in
//     runApp(MyApp());
//   }
// }
//
// // Not Logged In
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage());
//   }
// }
//
// // Already Logged In
// class MyAppLoggedIn extends StatelessWidget {
//   final UserModel userModel;
//   final User firebaseUser;
//
//   const MyAppLoggedIn({
//     Key? key,
//     required this.userModel,
//     required this.firebaseUser,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(userModel: userModel, firebaseUser: firebaseUser),
//     );
//   }
// }

// // ## get Storage

// import 'package:authentication/share_pref_get_storage/get_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:get_storage/get_storage.dart';
//
// void main() async {
//   await GetStorage.init();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: GetsStorage(),
//     );
//   }
// }

// ## Push Notification
// import 'package:authentication/firebase_options.dart';
// import 'package:authentication/push_notifications/FirebaseApi.dart';
// import 'package:authentication/push_notifications/home_page.dart';
// import 'package:authentication/push_notifications/notification_page.dart';
// import 'package:authentication/stream_builder_future_builder/future_builder.dart';
// import 'package:authentication/stream_builder_future_builder/stream_builder.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// final navigatorKey = GlobalKey<NavigatorState>();
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   await FirebaseApi().initNotifications();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//       navigatorKey: navigatorKey,
//       routes: {
//         '/notification_screen': (context) => const NotificationPage(),
//       },
//     );
//   }
// }

//## push Notification Main
import 'dart:convert';

import 'package:authentication/push_notification_main/message.dart';
import 'package:authentication/push_notification_main/pushnoti.dart';
import 'package:authentication/push_notification_main/serverkey.dart';
import 'package:authentication/push_notifications/home_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;

final GlobalKey<NavigatorState> nevegatorkey = GlobalKey();

Future bg_notification(RemoteMessage message) async {
  if (message.notification != null) {
    print("Message received in Bg");
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  String? token = await FirebaseMessaging.instance.getToken();
  print("token $token");
  FirebaseMessaging.onBackgroundMessage(bg_notification);
  PushNotifications.init();
  PushNotifications.localNotiInit();
  final message = await FirebaseMessaging.instance.getInitialMessage();
  if (message != null) {
    Future.delayed(
      Duration(seconds: 1),
      () {
        nevegatorkey.currentState!.pushNamed("/message", arguments: message);
      },
    );
  }
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: nevegatorkey,
      routes: {
        "/": (context) => HomeScreen(),
        "/message": (context) => Message(),
      },
      title: "Flutter Push Notification",
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("onMessage: $message");
      String payloadData = jsonEncode(message.data);
      if (message.notification != null) {
        PushNotifications.showSimpleNotification(
            title: message.notification!.title!,
            body: message.notification!.body!,
            payload: payloadData);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("onMessageOpenedApp: $message");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("FCM Example"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Center(
            child: ElevatedButton(
                onPressed: () async {
                  final get = await get_server_key();
                  String token = await get.server_token();
                  await http.post(
                    Uri.parse(
                        "https://fcm.googleapis.com/v1/projects/authentication-e1b96/messages:send"),
                    headers: <String, String>{
                      'Content-Type': 'application/json',
                      'Authorization': 'Bearer $token',
                    },
                    body: jsonEncode(<String, dynamic>{
                      "message": {
                        "token":
                            'APA91bGKJkHsJ87rCBASZega2iYBv9sfU4jpdJ4N1Okg_BsM01lF0-eo-q_uFhzoZaHKAwr1lVSKpkrUo0b3AVp5CyRTmSoGA3G0vbeVFr4peTRjxKAJMc4',
                        "notification": {
                          "body": 'This is the push notification',
                          "title": 'Push Notification',
                        },
                      }
                    }),
                  );
                },
                child: Text("Firebase Cloud Messaging Example")),
          ),
        ],
      ),
    );
  }
}

// ## messaging_service

// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
//
// import 'firebase_options.dart';
// import 'messaging_service/home_page.dart';
// import 'messaging_service/notification_page.dart';
// // Importing custom files
//
// // Main function
// Future<void> main() async {
//   // Ensuring Flutter is initialized
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // Initializing Firebase
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//
//   // Running the app
//   runApp(const MyApp());
// }
//
// // MyApp widget
// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       // Starting point of the app
//       home: const HomePage(),
//     );
//   }
// }

// # All multiple Call

// import 'package:authentication/messaging_service/home_page.dart';
// import 'package:authentication/share_pref_get_storage/shared_pref.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
