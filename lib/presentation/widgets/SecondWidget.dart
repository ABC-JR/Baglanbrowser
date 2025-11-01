
import 'package:flutter/material.dart';

class SecondWidget extends StatelessWidget {
  const SecondWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 75,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(5),
    
      decoration: BoxDecoration(
        color: const Color.fromARGB(57, 5, 5, 5), // цвет здесь
        borderRadius: BorderRadius.circular(12),  // скруглённый прямоугольник
        // shape: BoxShape.circle, // НЕ используем, потому что width = infinity
      ),
    
      child: Row(
        children: const [
          Icon( 
            Icons.private_connectivity_outlined,
            color: Color.fromARGB(255, 97, 233, 6),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Information about your actions in the browser will not be available to other users of this device.',
              maxLines: 3,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromARGB(255, 204, 206, 202),
                
              ),
            ),
          ),
        ],
      ),
    );
  }
}
