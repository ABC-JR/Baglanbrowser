import 'package:browsing/data/model/SearchModel.dart';


abstract class Abstractsearching {
   Future<Searchmodel> fetchSearchResults(String query);
}