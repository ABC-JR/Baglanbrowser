import 'package:browsing/data/model/organic.dart';
import 'package:browsing/presentation/MoredetailScreen.dart';

import 'package:flutter/material.dart';

class MainResponce extends StatelessWidget {
  const MainResponce({super.key, required this.mainresponce});

  

  final List<organic>? mainresponce;
  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: mainresponce!.length,
      itemBuilder: (context, index) {
        final element = mainresponce![index];
        var lastlink = element.link.substring(12);
        var start = element.link.indexOf(".");
        var endoflink = lastlink.indexOf("/");
        lastlink = element.link.substring(start + 1, 12 + endoflink);
        return Card(
          margin: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(Icons.logo_dev_outlined),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lastlink),
                        Text(
                          element.link,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // const SizedBox(height: 5),
              ListTile(
                title: Text(
                  element.title,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 134, 16, 238),
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyBrowser(link: element.link),
                    ),
                  );

                },
              ),

              // const SizedBox(height: 7),
              Text(element.snippet),
              const SizedBox(height: 5),
            ],
          ),
        );
      },
    );
  }
}
