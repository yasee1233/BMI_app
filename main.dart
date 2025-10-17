// import 'package:demo_prj/IntroPage.dart';
// import 'package:flutter/material.dart';
// import 'dart:async';

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Splash Demo',
//       home: SplashScreen(),
//     );
//   }
// }

// class SplashScreen extends StatefulWidget {
//   @override
//   State<SplashScreen> createState() => SplashScreenState();
// }

// class SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Timer(Duration(seconds: 3), () {
//       Navigator.of(context).pushReplacement(
//         MaterialPageRoute(builder: (context) => MyHomePage()),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.deepPurpleAccent,
//       body: Center(
//         child: Icon(
//           Icons.account_circle,
//          color: Colors.white,
//          size:100 ,
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

// import 'package:demo_prj/IntroPage.dart';
import 'package:demo_prj/IntroPage.dart';
import 'package:demo_prj/MyProfile.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:demo_prj/main.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Splash screen',
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  //  static const String KEYLOGIN ="login";
  @override
  void initState() {
    super.initState();
    
    // Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => MyHomePage(),));
    WhereToGo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Container(child: Center(child: Icon(Icons.account_circle, size: 100))),
    );
  }

void WhereToGo() async{
var sharedPref = await SharedPreferences.getInstance();
var isLoggedIn = sharedPref.getBool('login');

   Timer(Duration(seconds: 3), (){
    if(isLoggedIn != null){
      if(isLoggedIn){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>Myprofile(),));
      }
      else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>MyHomePage(),));
      }
      }
      else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>MyHomePage(),));
    }
      
    });
}
  
}

