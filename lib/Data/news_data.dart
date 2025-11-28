import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/model/article_model.dart';

class News {
  List<ArticleModel> news = [];

  Future<void> getNews() async {
    String url =
        "https://newsdata.io/api/1/latest?apikey=pub_d7d1618ea40c4709a40e77b5ef8f2cca&country=in&language=en";

    var response = await http.get(Uri.parse(url));
    var jsonData = jsonDecode(response.body);

    if (jsonData['status'] == 'success') {
      List results = jsonData["results"];

      for (var element in results) {
       
        if (element["link"] == null || element["link"] == "") continue;

        
        ArticleModel articleModel = ArticleModel(
          // articl_id: element["article_id"] ?? "",
          title: element["title"] ?? "",
          description: element["description"] ?? "",
          link: element["link"] ?? "",
          urlToImage: element["image_url"] ?? "", 
          // content: element["content"] ?? "",
        );

        news.add(articleModel);
      }
    } else {
      print("API Error!");
    }
  }
}

class ArticleNews {
  List<ArticleModel> News = [];

  Future<void> getNews(String category) async {
    String url =
        "https://newsdata.io/api/1/latest?apikey=pub_d7d1618ea40c4709a40e77b5ef8f2cca&category=$category&country=in&language=en";

    var response = await http.get(Uri.parse(url));
    var jsonData = jsonDecode(response.body);

    if (jsonData['status'] == 'success') {
      List results = jsonData["results"];

      for (var element in results) {
       
        if (element["link"] == null || element["link"] == "") continue;

        
        ArticleModel articleModel = ArticleModel(
          // articl_id: element["article_id"] ?? "",
          title: element["title"] ?? "",
          description: element["description"] ?? "",
          link: element["link"] ?? "",
          urlToImage: element["image_url"] ?? "", 
          // content: element["content"] ?? "",
        );

        News.add(articleModel);
      }
    } else {
      print("API Error!");
    }
  }
}
