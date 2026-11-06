
import 'package:flutter/material.dart';

class Operators extends StatefulWidget {
  const Operators({super.key});

  @override
  State<Operators> createState() => _OperatorsState();
}

 calculation1 (){

  double customerRating = 5;
  bool isVerified = true ;

  bool cond1 = (customerRating > 4.5 && isVerified == true) ;
  print(cond1);

  double distance = 17;
  bool vipMember = true ;

  bool cond2 = (distance > 15 || vipMember == true) ;
  print(cond2) ;

  bool isSuspended = false ;
  bool cond3 = (!isSuspended) ;
  print(cond3) ;

  bool highPriority = (cond1 == true && cond2 == true && cond3 == true ) ;
  print("High priority => $highPriority") ;
 }

class _OperatorsState extends State<Operators> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ElevatedButton(
          onPressed: (){
            calculation1() ;
          },
          child: Center(child: Text("press")) ,
      ),
    );
  }
}
