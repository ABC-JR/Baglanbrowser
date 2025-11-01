import 'package:browsing/data/model/knowledgeGraph.dart';
import 'package:browsing/data/model/organic.dart';
import 'package:browsing/data/model/peopleAlsoAsk.dart';
import 'package:browsing/data/model/relatedSearches.dart';

class Searchmodel {
  final List<relatedSearches>? relatedsearches;
  final List<peopleAlsoAsk>? peoplealsoask;
  final List<organic>? mainresponce;
  final List<knowledgeGraph>? knowledgegraph;


  Searchmodel({
    this.knowledgegraph , 
    this.mainresponce , 
    this.peoplealsoask , 
    this.relatedsearches
  });

}



