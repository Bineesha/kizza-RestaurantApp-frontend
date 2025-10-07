import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_arc_text/flutter_arc_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kizza_app/components/responsive.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _namecontroller = TextEditingController();
  bool isChecked = true;
  String? selectedChoice; // Variable to hold the selected value

  // List of choices
  final List<String> choices = [
    'Merchant',
    'Customer',
    'Master',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Container(
        decoration: BoxDecoration(
            // image: DecorationImage(
                
            //     alignment: Alignment.bottomRight,
            //     image: AssetImage(
            //       'assets/images/kizza_menu.jpg',
            //     )),
            gradient: LinearGradient(colors: [
              Color.fromARGB(255, 249, 246, 236),
              Color.fromARGB(255, 221, 221, 176),
              Color.fromARGB(255, 149, 149, 121),
            ])),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Stack(
           
            alignment: Alignment.topRight,
            
            children:[ 
              Positioned(
              top: -200,
             bottom: 200,
              right: -100,
              child: Container(
  width: 200, // Adjust width as needed
  height: 200, // Adjust height as needed
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage('assets/images/login_page_food.jpg'), // Replace with your image path
      fit: BoxFit.cover, // Adjust fit as needed
    ),
    borderRadius: BorderRadius.circular(100), // Rounded corners
    
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.20),
        spreadRadius: 8,
        blurRadius: 10,
        offset: Offset(0, 3), // Position of shadow
      ),
    ],
  ),
)), Positioned(
               top: -200,
             bottom: 200,
              right: 300,
              child: Container(
  width: 200, // Adjust width as needed
  height: 200, // Adjust height as needed
  decoration: BoxDecoration(
    image: DecorationImage(
      image: AssetImage('assets/images/login_page_food.jpg'), // Replace with your image path
      fit: BoxFit.cover, // Adjust fit as needed
    ),
    borderRadius: BorderRadius.circular(100), // Rounded corners
    
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.20),
        spreadRadius: 8,
        blurRadius: 10,
        offset: Offset(0, 3), // Position of shadow
      ),
    ],
  ),
)),

//  Padding(
//   padding: const EdgeInsets.only(right: 100),
//   child: Column(
//     children: [
//       Text("KIZZA CAFE",
//                           textAlign: TextAlign.center,
//                           style: GoogleFonts.aladin(
//                               textStyle: TextStyle(
//                                   fontSize: 43,
//                                   color: Color.fromARGB(255, 64, 96, 61),
//                                   ))),
//                                   SizedBox(height: 50,),
//     ArcText(
//       radius: 30,
//       text: "Kizza cafe",
                        
//                         textStyle: GoogleFonts.aladin(
//                             textStyle: TextStyle(
//                                 fontSize: 30,
//                                 color: Color.fromARGB(255, 64, 96, 61),
//                                 )),startAngle:350, // Adjust for positioning
             
//               direction: Direction.clockwise,),
//     ],
//   ),
                              
// ),
              Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
               
                DropdownButton<String>(
                    borderRadius: BorderRadius.circular(18),
                    dropdownColor: Color.fromARGB(255, 221, 221, 176),
                    hint: Text('Select a choice'),
                    value: selectedChoice,
                    items: choices.map((String choice) {
                      return DropdownMenuItem<String>(
                        value: choice,
                        child: Text(
                          choice,
                          style: TextStyle(
                              color: Colors.black,
                              fontStyle: FontStyle.italic,
                              fontSize: 16),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedChoice = newValue; // Update the selected value
                      });
                    }),
                Container(
                  height: 70.w,
                  width: 300.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 221, 221, 176),
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(20)),
                  child: TextFormField(
                    controller: _namecontroller,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      contentPadding:
                          REdgeInsets.only(left: 40, top: 20, bottom: 20),
                      hintText: " User Name",
                      icon: Icon(Icons.person),
                      iconColor: Color.fromARGB(255, 149, 149, 121),
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 149, 149, 121),
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Container(
                  height: 70.w,
                  width: 300.w,
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 221, 221, 176),
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(20)),
                  child: TextFormField(
                    validator: (value) {
                      if (value!.length > 9) {
                        return 'Phone number must be 10 digits';
                      }
                      return null; // Return null if validation passes
                    },
                    style: TextStyle(color: Colors.black, fontSize: 16.sp),
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      contentPadding:
                          REdgeInsets.only(left: 15, top: 20, bottom: 20),
                      hintText: "Mobile Number",
                      icon: Icon(Icons.phone),
                      iconColor: Color.fromARGB(255, 149, 149, 121),
                      hintStyle: TextStyle(
                        color: Color.fromARGB(255, 149, 149, 121),
                        fontSize: 16,
                      ),
                      border: InputBorder.none,
                      prefixText: "+91 ",
                      prefixStyle: TextStyle(
                          color: Color.fromARGB(255, 149, 149, 121),
                          fontSize: 16),
                    ),
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
               
                ElevatedButton(
                  onPressed: () {},
                  child: Text(
                    "Sign in ",
                    style: TextStyle(
                      color: Color.fromARGB(255, 249, 246, 236),
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 149, 149, 121),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    minimumSize: Size(300, 70),
                  ),
                ),
                SizedBox(height: 10,),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Dont have an account ",
                          style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold)),
                      SizedBox(
                        width: 8,
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Sign_up ',
                          style: TextStyle(fontSize: 14,
                              color: Color.fromARGB(255, 91, 145, 93),
                              decorationColor: Color.fromARGB(255, 91, 145,
                                  93), // You can use any color for the link
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              ),]
          ),
        ),
      ),
    ));
  }
}
