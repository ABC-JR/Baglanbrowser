
import 'package:browsing/data/model/knowledgeGraph.dart';


import 'package:flutter/material.dart';
class KnowledgeWidget extends StatelessWidget {
  const KnowledgeWidget({
    super.key,
    required this.element,
    required this.moreinfo,
  });

  final knowledgeGraph element;
  final MoreInfo moreinfo;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 255, 255, 255),
      child: Column(
        children: [
          if(element.title != null) 
                      Row( 
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,                                  
            children: [
              Column( 
                children: [
                   Text(
                element.title ?? '',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 20
                ),
              ),
              Text("${moreinfo.Founded}"),
                ],
              ) ,
              if (element.imageUrl != null)
                Image.network(
                  element.imageUrl!,
                  width: 50,
                  height: 50,
                  alignment: AlignmentGeometry.topLeft,
                ),
            ],
          ),

            

            SizedBox(
                height: 10,
              ) , 
          
          
          Text(element.allinfo ?? ' '),
            SizedBox(
                height: 10,
              ) , 
          
    
      
            if(moreinfo.CEO != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("CEO"),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6, // например, 60% ширины
                  child: Text(
                    "${moreinfo.CEO}",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),


              
            SizedBox(
                height: 8,
              ) , 
        
          if(moreinfo.Founders != null)
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text("Founders"),
                Text("${moreinfo.Founders}"),
              ],
            ),
          SizedBox(
                height: 8,
              ) , 
          if(moreinfo.Headquarters != null)

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text("Headquarters"),
                Text("${moreinfo.Headquarters}"),
              ],
            ),
            
          SizedBox(
                height: 8,
              ) , 
          if(moreinfo.Products != null)
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text("Products"),
                Text("${moreinfo.Products}"),
              ],
            ),
             SizedBox(
                height: 8,
              ) , 
          if(moreinfo.Sales != null)
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text("Sales"),
                Text("${moreinfo.Sales}"),
              ],
            ),

             SizedBox(
                height: 8,
              ) , 
          if(moreinfo.Subsidiaries != null)
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text("Subsidiaries"),
                Text("${moreinfo.Subsidiaries}"),
              ],
            ),
    
          
        ],
      ),
    );
  }
}
