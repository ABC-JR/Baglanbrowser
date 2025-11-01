
import 'package:flutter/material.dart';
import 'dart:ui';
class FirstWidget extends StatelessWidget {
  const FirstWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150, 
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(10),
      alignment: Alignment.center,
      color: const Color.fromARGB(57, 5, 5, 5),
      child: Column(
        children: [
          Row(children: [
            Icon(Icons.security , color: Colors.white,) , 
            SizedBox(width: 5,) , 
           Text("Privacy Hub" ,style: TextStyle(color: Colors.white),)
          ],
          ) , 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
            width: 100,
            height: 100,
            child:Column( 
              children: [
                Text("22K" , style: TextStyle(fontSize: 22 , color:const Color.fromARGB(255, 234, 89, 11) )) ,
                Text("Trackers & Ads Blocked" , style: TextStyle(fontSize: 12 , color: Colors.white ) , textAlign: TextAlign.center,)
              ],
            )
           
          
          ) ,
           Container(
            width: 100,
            height: 100,
            child:Column( 
              children: [
                Text("688 MB" , style: TextStyle(fontSize: 22 , color:Color.fromARGB(255, 78, 11, 234) )) ,
                Text("Est. Data Saved" , style: TextStyle(fontSize: 12 , color: Colors.white ) , textAlign: TextAlign.center,)
              ],
            )
           
          
          ) ,
           Container(
            width: 100,
            height: 100,
            child:Column( 
              children: [
                Text("18min" , style: TextStyle(fontSize: 22 , color:Color.fromARGB(255, 247, 246, 246) )) ,
                Text("Est. Time Saved" , style: TextStyle(fontSize: 12 , color: Colors.white ) , textAlign: TextAlign.center,)
              ],
            )
           
          
          ) ,
              
            ],
          )                    
        ],
      ),
    );
  }
}
