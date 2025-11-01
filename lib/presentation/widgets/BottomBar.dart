import 'package:browsing/data/model/SearchModel.dart';
import 'package:browsing/data/repository/Searching.dart';
import 'package:browsing/presentation/SearchScreen.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

class BottomBar extends StatelessWidget {
  String relatedSearchesfrom = "";

  final Function(Searchmodel) onsearchmethod;
  BottomBar({
    super.key,
    required this.onsearchmethod,
    required this.relatedSearchesfrom,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.black.withOpacity(0.4),
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              /// ✅ Ограничиваем ширину TextField
              Expanded(
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Do you want to interest someone?',
                    hintStyle: const TextStyle(color: Colors.white70),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white70),
                    ),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.2),
                  ),
                  onSubmitted: (value) async {
                    final response = await Searchingmethod(value);
                    relatedSearchesfrom = value;
                    onsearchmethod(response);
                  },
                ),
              ),

              const SizedBox(width: 8),

              /// Иконка справа
              relatedSearchesfrom == ""

                  ? IconButton(onPressed: () => {
                     Navigator.push(context, MaterialPageRoute(
                      builder: (context) => SearchScreen()
                    ))
                  } 
                  
                  , icon:  Icon(Icons.home, color: Colors.white  ))
                  
                  : const Icon(Icons.search, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Future<Searchmodel> Searchingmethod(String text) {
    return Searching().fetchSearchResults(text);
  }
}
