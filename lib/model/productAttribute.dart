import 'package:receipes/model/product.dart';

class ProductAttribute {
  final String label;
  final String value;
  final bool isDynamic;

  ProductAttribute({
    required this.label,
    required this.value,
    this.isDynamic = false,
  });
}
