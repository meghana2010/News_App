
import 'package:flutter/material.dart';
import 'package:news_app/Data/category_data.dart';
import 'package:news_app/Data/news_data.dart';
import 'package:news_app/features/article_view.dart';
import 'package:news_app/features/category.dart';
import 'package:news_app/model/article_model.dart';
import 'package:news_app/model/category_model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<CategoryModel> categories = [];
  List<ArticleModel> articles = [];
  bool _loading=true;
@override
  void initState() {
    categories = getCategory();
    // TODO: implement initState
    super.initState();
    ArticleNews();
  }
  ArticleNews() async {
    News newsClass = News();
    await newsClass.getNews();  
    articles = newsClass.news;
    setState(() {
      _loading = false;
    });
  } 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Flutter'),
            Text('News', style: TextStyle(color: Colors.blue),),
          ],
        ),
        elevation: 0,),
        body: _loading ? Center(
          child: Container(
            child: Center(
              child: CircularProgressIndicator(),
            ) )) : Container(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                height: 70,
                    child: ListView.builder(
                      itemCount: categories.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index){
                        return CategoryTile(
                            imageUrl: categories[index].imageUrl,
                            categoryName: categories[index].categoryName,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20,),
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

class CategoryTile extends StatelessWidget {
  // const CategoryTile({super.key});
  final String imageUrl, categoryName;
  CategoryTile({required this.imageUrl, required this.categoryName});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 16),
      child: ClipRRect(
        
        borderRadius: BorderRadius.circular(6),
        child: GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryNews(
              category: categoryName.toLowerCase(),
            )));
          },
          child: Stack(
            children: [
              Image.network(imageUrl, height: 70, width: 140, fit: BoxFit.cover,),
              Container(
                alignment: Alignment.center,
                height: 70, width: 140,
                decoration: BoxDecoration(
                  color: Colors.black26,
                ),
                child: Text(categoryName, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),),
              ),
            ],
          ),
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