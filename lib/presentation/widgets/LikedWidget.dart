import 'package:browsing/presentation/MoredetailScreen.dart';
import 'package:flutter/material.dart';

class LikesSitesWidget extends StatelessWidget {
  const LikesSitesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround
       ,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MyBrowser(
                  link: "https://www.youtube.com/",
                ),
              ),
            );
          },
    
          icon: Image.network(
            height: 60,
            width: 60,
            "https://cdn-icons-png.flaticon.com/512/1384/1384060.png",
          ),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MyBrowser(link: "https://chatgpt.com/"),
              ),
            );
          },
    
          icon: Image.network(
            height: 60,
            width: 60,
            "https://static.vecteezy.com/system/resources/previews/021/059/825/non_2x/chatgpt-logo-chat-gpt-icon-on-green-background-free-vector.jpg",
          ),
        ),
         IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MyBrowser(link: "https://www.instagram.com/"),
              ),
            );
          },
    
          icon: Image.network(
            height: 60,
            width: 60,
            "https://upload.wikimedia.org/wikipedia/commons/a/a5/Instagram_icon.png",
          ),
        ),
         IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MyBrowser(link: "https://www.reddit.com/"),
              ),
            );
          },
    
          icon: Image.network(
            height: 60,
            width: 60,
            "https://cdn.jim-nielsen.com/ios/512/reddit-2025-04-13.png?rf=1024",
          ),
        ),
    
      ],
    );
  }
}
