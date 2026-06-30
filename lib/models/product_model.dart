import 'dart:convert';

class ProductModel{
  //inisialisasi variabel data
  final String name;
  final String description;
  final int price;

ProductModel({
  required this.name,
  required this.description,
  required this.price,
});

//obect → Map
Map<String, dynamic> toMap() {
  return {
    'nama': name,
    'description': description,
    'price': price,
  };
}

//Map → Object
factory ProductModel.fromMap(
  Map<String, dynamic> map,
) {
  return ProductModel(
    name: map['name'] ??'',
    description: map['description'] ??'',
    price: map['price'] ?? 0,
  );
}

//object → json string
String toJson() => jsonEncode(toMap());

//json string → objek
factory ProductModel.fromJson(String source) {
  return ProductModel.fromMap(
    jsonDecode(source),
  );
}

}