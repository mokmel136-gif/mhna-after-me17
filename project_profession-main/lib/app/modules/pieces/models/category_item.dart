
class CategoryItem {
  final int id;
  final String title;
  final String icon;


  CategoryItem({
    required this.id,
    required this.title,
    required this.icon,

  });

  factory CategoryItem.fromJson(Map<String,dynamic>json){
    return CategoryItem(
        id: json['id'],
        title: json['title'],
        icon: json['icon'],

    );
  }

  Map<String,dynamic>json(){
    return{
      'id':id,
      'title':title,
      'icon':icon,
    };
  }

}