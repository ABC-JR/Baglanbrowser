import 'package:browsing/data/model/SearchModel.dart';
import 'package:browsing/data/model/knowledgeGraph.dart';
import 'package:browsing/data/model/organic.dart';
import 'package:browsing/data/model/peopleAlsoAsk.dart';
import 'package:browsing/data/model/relatedSearches.dart';
import 'package:browsing/data/repository/Searching.dart';
import 'package:browsing/presentation/widgets/BottomBar.dart';
import 'package:browsing/presentation/widgets/FirstWidget.dart';
import 'package:browsing/presentation/widgets/LikedWidget.dart';
import 'package:browsing/presentation/widgets/MainKnowledgeWidget.dart';
import 'package:browsing/presentation/widgets/MainResponceWidget.dart';
import 'package:browsing/presentation/widgets/PeopleAskWidget.dart';
import 'package:browsing/presentation/widgets/RelatedSearchesWidget.dart';
import 'package:browsing/presentation/widgets/SecondWidget.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Searchmodel? responcefromsearch;

  List<relatedSearches>? relatedsearches;
  List<peopleAlsoAsk>? peoplealsoask;
  List<organic>? mainresponce;
  List<knowledgeGraph>? knowledgegraph;

  String relatedSearchesfrom = "";

  // 🔹 фоновые изображения
  final List<String> backgrounds = [
    "images/wallpaperback.jpg",
    "images/secondscreen.jpg",
    "images/3.jpg",
    "images/4.jpg",
    "images/5.jpg",
    "images/6.jpg",
    "images/7.jpg",
    "images/8.jpg",
    "images/9.jpg",
    "images/10.jpg",
    "images/11.jpg",
    "images/12.jpg",
    "images/13.jpg",
  ];

  int currentIndex = 0;

  void _nextBackground() {
    setState(() {
      currentIndex = (currentIndex + 1) % backgrounds.length;
    });
  }

  void _previousBackground() {
    setState(() {
      currentIndex = (currentIndex - 1 + backgrounds.length) % backgrounds.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 🔹 Смена фона свайпом
          Positioned.fill(
            child: GestureDetector(
              onHorizontalDragEnd: (details) {
                if (details.primaryVelocity! < 0) {
                  _nextBackground();
                } else {
                  _previousBackground();
                }
              },
              child: AnimatedSwitcher(
                duration: const Duration(seconds: 1),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: Container(
                  key: ValueKey(backgrounds[currentIndex]),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(backgrounds[currentIndex]),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 🔹 Основной контент
          SafeArea(
            child: (responcefromsearch == null
                    // responcefromsearch?.knowledgegraph?.isEmpty == true
                    )
                ? Column(
                    children: [
                      const SizedBox(height: 20),
                      const FirstWidget(),
                      const SecondWidget(),
                      const SizedBox(height: 20),
                      const LikesSitesWidget(),
                      const Expanded(child: SizedBox()),
                    ],
                  )
                : SingleChildScrollView(

                    child: Expanded(child: 
                    
                    
                    Column(
                      children: [
                        MainKnowledgeWidget(
                            knowledgegraph: knowledgegraph ?? []),
                        MainResponce(mainresponce: mainresponce ?? []),
                        PeopleAlsoAskWidget(
                            peoplealsoask: peoplealsoask ?? []),

                        // 🔹 Исправленный блок RelatedSearchesWidget
                        RelatedSearchesWidget(
                          relatedsearches: relatedsearches,
                          ontapMethod: (value) async {
                            var response =
                                await Searching().fetchSearchResults(value);
                            setState(() {
                              responcefromsearch = response;
                              // relatedsearches = response.relatedsearches;
                              // peoplealsoask = response.peoplealsoask;
                              mainresponce = response.mainresponce;
                              // knowledgegraph = response.knowledgegraph;
                              // relatedSearchesfrom = value;
                            });
                          },
                        ),
                      ],
                    ),
                    )
                  ),
         
          ),
        ],
      ),

      // 🔹 Нижняя панель поиска
      bottomNavigationBar: BottomBar(
        onsearchmethod: (res) {
          setState(() {
            responcefromsearch = res;
            relatedsearches = res.relatedsearches;
            peoplealsoask = res.peoplealsoask;
            mainresponce = res.mainresponce;
            knowledgegraph = res.knowledgegraph;
          });
        },
        relatedSearchesfrom: relatedSearchesfrom,
      ),
    );
  }
}
