
// // import 'dart:async';

// // // import 'package:demo_prj/main.dart';
// // import 'package:flutter/material.dart';
// // // class RoundedButton extends StatelessWidget{
// // //   final String btname;
// // //   final  Icon? icon;
// // //   final Color? bgcolor;
// // //   final TextStyle? textStyle;
// // //   final VoidCallback? callBack;
// // //   RoundedButton({
// // //    required this.btname,
// // //     this.bgcolor=Colors.blue,
// // //     this.textStyle,
// // //     this.icon,
// // //     this.callBack}
// // //   );
// // //     @override
// // //   Widget build(BuildContext context) {
// // //     return ElevatedButton(onPressed:  (){
// // //     callBack!();
// // //     }, child: icon != null ?Row(
// // //       mainAxisAlignment: MainAxisAlignment.center,
// // //       children: [
// // //         icon!,
// // //         Container(
// // //           width:11,
// // //         ),
// // //         Text(btname, style:textStyle,)
// // //       ],
// // //     ):Text(btname, style:textStyle,
// // //     ),
     
// // //     );
// // //   }
// // // }
// // // class Intropage extends StatelessWidget{
// // //   @override
// // //   Widget build(BuildContext context){
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: Text('Intro'),
// // //       ),
// // //       body: Center(
// // //         child: Column(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             Text('Welcome', style: TextStyle(fontSize: 35,
// // //             fontWeight: FontWeight.w500
// // //             ),),
// // //             SizedBox(
// // //               height: 15,
// // //             ),
// // //             ElevatedButton(onPressed: (){
// // //               Navigator.push(
// // //                 context ,MaterialPageRoute(builder: (context)=> MyHomePage(),),);
// // //             }, child: Text('Next'),
// // //             ),
// // //           ],
// // //         ),
// // //       )
// // //     );
// // //   }
// // // }
// // class IntroPage extends StatefulWidget {
// //   @override
// //   State<IntroPage> createState() => _IntroPage();
// // }

// // class _IntroPage extends State<IntroPage> {
// //   @override
// //   void initState(){
// //     super.initState();
// //     Timer(Duration(seconds: 2),(){
// //     Navigator.pushReplacement(context,MaterialPageRoute(builder: (Context)=> IntroPage(),), );
// //     });
// //   }
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //    body: Container(
// //     color: Colors.blue,
// //     child: Center(
// //       child: Text("Yaseen app",style: TextStyle(fontSize: 20,
// //       color: Colors.red),),
// //     ),
// //    )
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// class IntroPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Detail'),
//       ),
//       body: Center(
//         child: Container(
//           child:Hero(tag: 'background',
//           child: Image.asset('assets/images/Harun pic.jpg'),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:ui';
import 'package:demo_prj/MyProfile.dart';
import 'package:demo_prj/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:demo_prj/IntroPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage>
    {
      var loginController =TextEditingController(); 
      var passController =TextEditingController();
  @override
  initState(){
    super.initState();
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Center(child:  Text('Login page'))),
      body:Container(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: const EdgeInsets.all(21.0),
            child: Icon(Icons.account_circle,size:100,color: Colors.blue,),),
            TextField(
              controller: loginController,
              decoration: InputDecoration(
              label:Text('GMAIL'),
              border:OutlineInputBorder(
                borderRadius: BorderRadius.circular(21)
              ),
              ),
            ),
            SizedBox(height:16),
             TextField(
              controller: passController,
              decoration: InputDecoration(
              label:Text('PASSWORD'),
              border:OutlineInputBorder(
                borderRadius: BorderRadius.circular(21)
              ),
              ),
            ),

          SizedBox(height: 16),
            ElevatedButton(onPressed: ()async{
              var sharedPref =await SharedPreferences.getInstance();
              sharedPref.setBool('login', true);
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Myprofile(),));
            }, child: Text('login')),
      
          ],
        ),
      )
    );
}
   }