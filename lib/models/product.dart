class Product{
  final String id;
  final String name;
  final String brand;
  final String category;
  final double price;
  final String specs;
  final String warranty;
  final List<String> colors;
  final String iconName;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.specs,
    required this.warranty,
    required this.colors,
    required this.iconName,
  });
  Map<String,dynamic>toJson()=>{
    'id':id,
    'name':name,
    'brand':brand,
    'category':category,
    'price':price,
    'specs':specs,
    'warranty':warranty,
    'colors':colors,
    'iconName':iconName,
  };
  factory Product.fromJson(Map<String,dynamic>json)=>Product(
    id:json['id'],
    name:json['name'],
    brand:json['brand'],
    category:json['category'],
    price:json['price'],
    specs:json['specs'],
    warranty:json['warranty'],
    colors:List<String>.from(json['colors']),
    iconName:json['iconName'],
  );
}