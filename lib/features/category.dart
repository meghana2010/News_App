import 'package:flutter/material.dart';
import 'package:news_app/Data/news_data.dart';
import 'package:news_app/features/article_view.dart';

import 'package:news_app/model/article_model.dart';

class CategoryNews extends StatefulWidget {
  
  final String category;
  CategoryNews({required this.category});

  @override
  State<CategoryNews> createState() => _CategoryNewsState();
}

class _CategoryNewsState extends State<CategoryNews> {
  List<ArticleModel> articles = [];
  
  bool _loading=true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ArticleCategoryNews();
  }
  ArticleCategoryNews() async {
    ArticleNews newsClass = ArticleNews();
    await newsClass.getNews(widget.category); 
    articles = newsClass.News;
    setState(() {
      _loading = false;
    });
  } 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Flutter"),
            Text("News", style: TextStyle(color: Colors.blue)),
          ],
        ),
        elevation: 0,
      ),
      body:  _loading ? Center(
          child: Container(
            child: Center(
              child: CircularProgressIndicator(),
            ) )):Container(
        child: Column(
          children: [
            Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: ListView.builder(
                        itemCount: articles.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index){
                         return BodyTile(
  imageUrl: articles[index].urlToImage ?? "",
  title: articles[index].title ?? "",
  desc: articles[index].description ?? "",
  link: articles[index].link ?? "",
);

                        },
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

class BodyTile extends StatelessWidget {
  
  final String imageUrl, title, desc, link;
  BodyTile({required this.imageUrl, required this.title, required this.desc, required this.link});

  @override
  Widget build(BuildContext context) {
    return Container(
      // decoration: BoxDecoration(
      //   // borderRadius: BorderRadius.circular(6),
      //   color: Colors.black,
      // ),
      child: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => ArticleView(
            bodyUrl: link,
            
          )),
          
          );
        },
        child: Column(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(6),
              child: Image.network(imageUrl),
              ),
              Container(
                
              ),
            SizedBox(height: 8,),
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),),
            SizedBox(height: 8,),
            Text(desc),
            SizedBox(height: 16,),
          ],
        ),
      ),
    );
  }
}