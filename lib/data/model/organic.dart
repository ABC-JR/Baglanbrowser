class organic{
  final String title;
  final String link;
  final String snippet;
  final String position;
  final List<Sitelinks>? sitelinks;

  organic(
    {
      required this.title ,
      required this.link , 
      required this.snippet , 
      required this.position , 
      this.sitelinks
    }
  );

}



class Sitelinks{
  final String title;
  final String link;
  Sitelinks(
    {
      required this.link ,
      required this.title
    }
  );
}
