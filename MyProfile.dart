

// // import 'package:flutter/material.dart';
// // // import 'package:demo_prj/main.dart';

// // class Profile extends StatelessWidget{
// //   var nameHome;
// //   Profile( this.nameHome);
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('My profile'),
// //       ),
// //       body: Container(
// //         color: Colors.blue,
// //         child: Center(
// //           child: Column(
// //             mainAxisAlignment: MainAxisAlignment.center,
// //             children: [
// //               Text("Welcome,$nameHome",style: TextStyle(fontSize: 35,color: Colors.black),),
// //               ElevatedButton(onPressed: (){
// //                 Navigator.pop(context);
// //               }, child: Text('Back')),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//  import 'package:flutter/material.dart';
//  import 'dart:ui';
//  class MyProfile extends StatelessWidget{
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(appBar: AppBar(title: Center(child: Text('Home'),),),
//     body: Container(
//       color: Colors.blue.shade100,
//       child: Center(
//         child: Icon(Icons.home,size:100,color: Colors.white,),
//       ),
//     ),
//     );
//   }
//  }
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
         ),
      home:  Myprofile(),
      );
    
  }
}
class Myprofile extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return MyprofileState();
  }
}
class MyprofileState extends State<Myprofile>{
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result= "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('MYBMI'), 
      ),
      body:Container(
          color: Colors.blue,
        child: Center(
          child: Container(
            width: 400,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('BMI',style: TextStyle(
                  fontSize: 35,fontWeight: FontWeight.w500,
                ),
                ),
             SizedBox(
              height: 50,
             ),
                TextField(
                  controller:wtController ,
                  decoration: InputDecoration(
                    label: Text('Enter Your Weight in kg'),
                    prefixIcon: Icon(Icons.line_weight)
                  ),
                  keyboardType: TextInputType.numberWithOptions(),
                ),
              SizedBox(
                height: 11,
              ),
                TextField(
                  controller: ftController,
                  decoration: InputDecoration(
                    label: Text('Enter Your Height in Feet '),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.numberWithOptions(),
                ),
                SizedBox(
                  height: 11,
                ),
                  TextField(
                    controller: inController,
                    decoration: InputDecoration(
                     label: Text('Enter Your inch'),
                     prefixIcon: Icon(Icons.height),
                    ),
                    keyboardType: TextInputType.numberWithOptions(),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    ElevatedButton(onPressed:  (){
                     
                     
                      var wt = wtController.text.toString();
                      var ft = ftController.text.toString();
                      var inch = inController.text.toString();
        
                      if(wt!="" && ft!="" && inch!=""){
        
                          var iWT= int.parse(wt);
                          var iFT= int.parse(ft);
                          var iInch= int.parse(inch);
        
                          var tInch = (iFT*12)+ iInch;
                          var tcm = tInch*2.54;
                          var tM = tcm/100;
                          var bmi = iWT/(tM*tM);
                            setState(() {
                          result ="Your BMI is : ${bmi.toStringAsFixed(3)}";
                            });
                              
                      }else{
                       setState(() {
                         result = "Please fill all the required blank";
                       });
                      }
                    }, child:Text("Calculate",style: TextStyle(fontSize: 20),)),
                    SizedBox(height: 11,),
                    Text(result, style: TextStyle(fontSize: 16),)
              ],
            ),
          ),
        ),
      )
      
    );
  }
 }
