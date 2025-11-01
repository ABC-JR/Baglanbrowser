class knowledgeGraph{ 
 
  final String? title;
  final String? type; 
  final String? website;
  final String? imageUrl;
  final String? allinfo; 
  final List<MoreInfo>? news;
  knowledgeGraph(
    {
      this.title, 
      this.type , 
      this.website ,
      this.imageUrl , 
      this.allinfo , 
      this.news
    }
  );



}


class MoreInfo{
  final String? Headquarters;
  final String? CEO;
  final String? Founded;
  final String? Sales;
  final String? Products;
  final String? Founders;
  final String? Subsidiaries;

  MoreInfo({
    this.CEO , 
    this.Founded , 
    this.Founders , 
    this.Headquarters , 
    this.Products , 
    this.Sales , 
    this.Subsidiaries
  }
  );

}
