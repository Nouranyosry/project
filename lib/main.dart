import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
   final value = 0.3;

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:Container(
          width: double.infinity,
          height:double.infinity,
          decoration: BoxDecoration(image:
           DecorationImage(image: AssetImage('images/ChatGPT Image Feb 18, 2026, 09_55_35 PM.png'),
           fit: BoxFit.cover,),
           ),
  
           child: Column(
            children: [
              SizedBox(height: 15,),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container( 
                  width:300 , 
                  height:50,
                  decoration: BoxDecoration(
                   color: const Color.fromARGB(255, 59, 55, 55).withValues(alpha: 0.2),
                   borderRadius: BorderRadius.circular(20),
                   border:Border.all(width: 2,color: Colors.white30)
                   ,boxShadow: [BoxShadow(
                   color: const Color.fromARGB(255, 180, 231, 225).withValues(alpha: 0.5),
                 
                  
                   )] 
                  ),
                  child: Center(
                    child: Text('Aqua Scope Rov ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontFamily: 'playfair'
                    ),),
                  ),
                ),
              ),

              // second part of column
              Row(
                children: [
                
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                    children: [
      
                       // كلمة Speed
                        Text(
                       "SPEED",
                          style: TextStyle(
                         color: Colors.white70,
                         fontSize: 12,
                         letterSpacing: 2,
                         ),
                         ),

                      SizedBox(height: 5),

                      // الدائرة اللي فيها النسبة
                    Container(
                   width: 60,
                   height: 60,
                   decoration: BoxDecoration(
                   shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.5),
                     border: Border.all(color: Colors.greenAccent, width: 2),
                   boxShadow: [
                   BoxShadow(
                   color:  const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                   blurRadius: 15,
                   )
              ],
        ),
             child: Center(
             child: Text(
            "${(value * 100).toInt()}%",
            style: TextStyle(
              color: Colors.greenAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      SizedBox(height: 10),

      // الشريط الاخضر
      Container(
        width: 25,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white30),
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 25,
            height: 200 * value,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.greenAccent,
                  Colors.cyanAccent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color:  const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                  blurRadius: 20,
                )
              ],
            ),
          ),
        ),
      ),
    ],
  ),
),

    //الاتنين مستطيل الشفافين اللي تحت
       Padding(padding: EdgeInsets.only(top:240,right:8),
         child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
           children: [
            //اول مستطيل
             Container(
                    width: 420,
                    height: 50,
                    decoration: BoxDecoration(
                    color: const Color(0xff02325D).withValues(alpha:0.3),

                   border: Border(
                  top: BorderSide(width:0.5, color: Colors.white30),
                  bottom: BorderSide(width: 0.5, color: Colors.white30),
                 ),

                 boxShadow: [
                 BoxShadow(
                 color: const Color.fromARGB(255, 180, 231, 225)
                 .withValues(alpha:0.05),
                 blurRadius: 8,
                 )
                 ],
                 ),
                 ),
                    

                    SizedBox(height: 3,),

                   // تاني مستطيل
                    Container(
                    width: 420,
                    height: 50,
                    decoration: BoxDecoration(
                    color: const Color(0xff02325D).withValues(alpha:0.3),

                   border: Border(
                  top: BorderSide(width:0.5, color: Colors.white30),
                  bottom: BorderSide(width: 0.5, color: Colors.white30),
                 ),

                 boxShadow: [
                 BoxShadow(
                 color: const Color.fromARGB(255, 180, 231, 225)
                 .withValues(alpha:0.05),
                 blurRadius: 8,
                 )
                 ],
                 ),
                 child:Row(  
                  //زرار emergency stop
                  children: [GestureDetector(
                    onTap: (){
                      print('Emergency stop');
                    },
                    child: Container(
                   width: 200,
                   height: 55,
                   alignment: Alignment.center,
                   decoration: BoxDecoration(
                   shape: BoxShape.rectangle,
                   color: Colors.red.shade900.withValues(alpha: 0.6), 
                   borderRadius: BorderRadius.circular(12),
                   border: Border.all(
                   color: Colors.redAccent,
                   width: 2,
                   ),
                   boxShadow: [
                   BoxShadow(
                   color: Colors.redAccent.withValues(alpha: 0.8), 
                   blurRadius: 20,
                   spreadRadius: 2,
                   ),
                   ],
                   ),
                   child: const Text(
                    "EMERGENCY STOP",
                   style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                   ),
                   ),
                  )
                  ),

                  GestureDetector(
                          onTap:(){
                           // زرار return to surface
                          },
                          child:Container(
                          width: 200,
                          height: 55,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: const Color(0xff02325D).withValues(alpha: 0.6), 
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.cyanAccent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.cyanAccent.withValues(alpha: 0.4), 
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Text(
                              "RETURN TO SURFACE",
                              style: TextStyle(
                          color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ) ,
                  )

                  ],
                 )
                 ),
                    
           
                ]),
       ),
// طالع لفوق
 
  Column(
    mainAxisAlignment: MainAxisAlignment.end,
    
    children: [
GestureDetector(
  onTap: () {
    print("Up");
  },
  child: Container(
    width: 100,
    height: 80,
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(
        color: Colors.cyanAccent,
        width: 2,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 24, 163, 255)
              .withValues(alpha: 0.6),
          blurRadius: 20,
        )
      ],
    ),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Transform.rotate(
            angle: -pi / 2,
            child: Icon(
              Icons.play_arrow,
              size: 40, 
              color: Colors.cyanAccent,
            ),
          ),
          SizedBox(height: 2),
          Text(
            "Up",
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  ),
),

  //نازل تحت
      GestureDetector(
  onTap: () {
    print("Down");
  },
  child: Container(
    width: 100,
    height: 80,
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(
        color: Colors.cyanAccent,
        width: 2,
      ),
      boxShadow: [
        BoxShadow(
          color: const Color.fromARGB(255, 24, 163, 255)
              .withValues(alpha: 0.6),
          blurRadius: 20,
        )
      ],
    ),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Transform.rotate(angle: pi / 2,
          child: Icon(
          Icons.play_arrow,
          size: 35,
          color: Colors.cyanAccent
            ),
          ),
          SizedBox(height: 2), 
          Text(
            "Down",
            style: TextStyle(
              color: Colors.cyanAccent,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  ),
),
SizedBox(height:6),
  
      // قدام
      GestureDetector(
        onTap: () {
          print("Forward");
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.4),
            border: Border.all(color: Colors.cyanAccent, width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                blurRadius: 15,
              )
            ],
          ),
          child: Transform.rotate(
           angle: -pi / 2,
           child: Icon(
            Icons.play_arrow,
            size: 35,
            color: Colors.cyanAccent,
          ),
        )
  
           
        
        ),
      ),
  
    
  
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
  
          // شمال
          GestureDetector(
            onTap: () {
              print("Left");
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.4),
                border: Border.all(color: Colors.cyanAccent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                    blurRadius: 15,
                  )
                ],
              ),
              child: Transform.rotate(
                angle: pi,
                child: Icon(
                Icons.play_arrow,
                size: 35,
                 color: Colors.cyanAccent,
                ),
              ),
            ),
          ),
  
          SizedBox(width: 55),
  
          // يمين
          GestureDetector(
            onTap: () {
              print("Right");
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.4),
                border: Border.all(color: Colors.cyanAccent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                    blurRadius: 15,
                  )
                ],
              ),
              child: Icon(
                Icons.play_arrow,
                color: Colors.cyanAccent,
                size: 35,
              ),
            ),
          ),
        ],
      ),
  
     
  
      // ورا
      GestureDetector(
        onTap: () {
          print("Backward");
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.4),
            border: Border.all(color: Colors.cyanAccent, width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 24, 163, 255).withValues(alpha: 0.6),
                blurRadius: 15,
              )
            ],
          ),
          child: Transform.rotate(angle: pi / 2,
          child: Icon(
          Icons.play_arrow,
          size: 35,
          color: Colors.cyanAccent
            ),
          ),
        ),
      ),
    
    ],
  ),
        
          

                ],

              )
            ],
           ),
           
        )
      ),
    );}}