import 'package:browsing/data/model/peopleAlsoAsk.dart';
import 'package:browsing/presentation/MoredetailScreen.dart';
import 'package:flutter/material.dart';

class PeopleAlsoAskWidget extends StatelessWidget {
  const PeopleAlsoAskWidget({
    super.key,
    required this.peoplealsoask,
  });

  final List<peopleAlsoAsk>? peoplealsoask;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (BuildContext context, int index) {
        var element = peoplealsoask![index];
         var lastlink = element.link.substring(12);
          var start = element.link.indexOf(".");
          var endoflink = lastlink.indexOf("/");
          lastlink = element.link.substring(start + 1, 12 + endoflink);
    
        return Card(
          color: Colors.white,
          child: Column(
            children: [
              Text("People Also Ask"  , textAlign: TextAlign.left ),
    
              ExpansionTile(
                title: Text("${element.question}"),
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.all(5),
                    child: 
                    Column(
                      children: [
                        Text("${element.snippet}"),
    
                        Padding(
                          padding: EdgeInsetsGeometry.all(
                            5,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.logo_dev_outlined,
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    Text(lastlink),
                                    Text(
                                      element.link,
                                      maxLines: 2,
                                      overflow: TextOverflow
                                          .ellipsis,
                                      softWrap: false,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          
    
                        ),
                        //  const SizedBox(height: 5),
                         ListTile(
                          title: Text(
                            element.title,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 134, 16, 238),
                            ),
                          ),
                          onTap: () =>  
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MyBrowser(link: element.link),
                            ),
                          )
                         )
                          
                                                                     
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      shrinkWrap: true,
      itemCount: peoplealsoask!.length,
    );
  }
}
