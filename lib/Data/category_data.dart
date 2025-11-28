
import 'package:news_app/model/category_model.dart';

List<CategoryModel> getCategory(){
  List<CategoryModel> category = [];
  CategoryModel categoryModel = CategoryModel("", "");
  categoryModel.categoryName = "Business";
  categoryModel.imageUrl = "https://plus.unsplash.com/premium_photo-1661772661721-b16346fe5b0f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
  category.add(categoryModel);
  categoryModel = CategoryModel("", "");
  categoryModel.categoryName = "Entertainment";
  categoryModel.imageUrl = "https://images.unsplash.com/photo-1499364615650-ec38552f4f34?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZW50ZXJ0YWlubWVudHxlbnwwfHwwfHx8MA%3D%3D";
  category.add(categoryModel);
  // categoryModel = CategoryModel("", "");
  // categoryModel.categoryName = "General";
  // categoryModel.imageUrl = "";
  // category.add(categoryModel);
  categoryModel = CategoryModel("", "");
  categoryModel.categoryName = "Health";
  categoryModel.imageUrl = "https://plus.unsplash.com/premium_photo-1673953509975-576678fa6710?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aGVhbHRofGVufDB8fDB8fHww";
  category.add(categoryModel);
  categoryModel = CategoryModel("", "");  
  categoryModel.categoryName = "Science";
  categoryModel.imageUrl = "https://plus.unsplash.com/premium_photo-1661432575489-b0400f4fea58?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8c2NpZW5jZXxlbnwwfHwwfHx8MA%3D%3D";
  category.add(categoryModel);
  categoryModel = CategoryModel("", "");  
  categoryModel.categoryName = "Sports";
  categoryModel.imageUrl = "https://plus.unsplash.com/premium_photo-1664537975122-9c598d85816e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8c3BvcnRzfGVufDB8fDB8fHww";
  category.add(categoryModel);
  categoryModel = CategoryModel("", "");  
  categoryModel.categoryName = "Technology";
  categoryModel.imageUrl = "https://plus.unsplash.com/premium_photo-1661963212517-830bbb7d76fc?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dGVjaG5vbG9neXxlbnwwfHwwfHx8MA%3D%3D";
  category.add(categoryModel);
  return category;
}
