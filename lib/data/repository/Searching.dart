import 'package:browsing/data/model/SearchModel.dart';
import 'package:browsing/data/model/knowledgeGraph.dart';
import 'package:browsing/data/model/organic.dart';
import 'package:browsing/data/model/peopleAlsoAsk.dart';
import 'package:browsing/data/model/relatedSearches.dart';
import 'package:browsing/data/repository/abstractsearching.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class Searching implements Abstractsearching {
  final dio = Dio();
  final String apiKey = "3c45432a41fc22118a3619d9d540ff370c7b4ca4";

  @override
  Future<Searchmodel> fetchSearchResults(String query) async {
    final response = await dio.get(
      "https://google.serper.dev/search?q=$query",
      options: Options(
        headers: {"X-API-KEY": apiKey},
      ),
    );

    final data = response.data;

    // 👇 просто достаёшь данные вручную
    final knowledge = data['knowledgeGraph'];
    final organicList = data['organic'] as List?;
    final peopleList = data['peopleAlsoAsk'] as List?;
    final relatedList = data['relatedSearches'] as List?;

    // 🔹 Собираем модель вручную
    final model = Searchmodel(
      knowledgegraph: knowledge != null
          ? [
              knowledgeGraph(
                title: knowledge['title'],
                type: knowledge['type'],
                website: knowledge['website'],
                imageUrl: knowledge['imageUrl'],
                allinfo: knowledge['description'],
                news: [
                  MoreInfo(
                    CEO: knowledge['attributes']?['CEO'],
                    Founded: knowledge['attributes']?['Founded'],
                    Founders: knowledge['attributes']?['Founders'],
                    Headquarters: knowledge['attributes']?['Headquarters'],
                    Products: knowledge['attributes']?['Products'],
                    Sales: knowledge['attributes']?['Sales'],
                    Subsidiaries: knowledge['attributes']?['Subsidiaries'],
                  ),
                ],
              )
            ]
          : [],
      mainresponce: organicList
              ?.map((e) => organic(
                    title: e['title'] ?? '',
                    link: e['link'] ?? '',
                    snippet: e['snippet'] ?? '',
                    position: e['position']?.toString() ?? '',
                    sitelinks: (e['sitelinks'] as List?)
                            ?.map((s) => Sitelinks(
                                  title: s['title'] ?? '',
                                  link: s['link'] ?? '',
                                ))
                            .toList() ??
                        [],
                  ))
              .toList() ??
          [],
      peoplealsoask: peopleList
              ?.map((e) => peopleAlsoAsk(
                    question: e['question'] ?? '',
                    snippet: e['snippet'] ?? '',
                    title: e['title'] ?? '',
                    link: e['link'] ?? '',
                  ))
              .toList() ??
          [],
      relatedsearches: relatedList
              ?.map((e) => relatedSearches(
                    query: e['query'] ?? '',
                  ))
              .toList() ??
          [],
    );


    debugPrint(model.knowledgegraph.toString());
    debugPrint("\n this data  alll about data \n${data}");

    return model;
  }
}
