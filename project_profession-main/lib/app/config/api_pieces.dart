import 'dart:convert';
import 'package:flutter/services.dart';
import '../modules/pieces/models/category_item.dart';
import '../modules/pieces/models/pieces_item.dart';


class ApiPieces{
  Future<void> getApi({required Function(List<CategoryItem> categories,List<PiecesItem>services)sc
  })async{
    final String res = await rootBundle.loadString("assets/json/piecesJson.json");
    final Map<String,dynamic> jsonData = jsonDecode(res);
    final List categoriesJson = jsonData['pieces_categories'];
    final List<CategoryItem> categoryList =
    categoriesJson.map((e) => CategoryItem.fromJson(e)).toList();

    final List servicesJson = jsonData['pieces'];
    final List<PiecesItem>  servicesList = servicesJson.map((e)=> PiecesItem.fromJson(e)).toList();

    sc(categoryList,servicesList);

  }
}