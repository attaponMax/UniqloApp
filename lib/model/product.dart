import 'package:receipes/model/productAttribute.dart';

class Catalog {
  String imgUrl;
  String imgTitle;
  String imgDescription;
  double price; // 👈 เพิ่มราคา
  List<ProductAttribute> productAttributes;

  // constructor
  Catalog(
    this.imgUrl,
    this.imgTitle,
    this.imgDescription,
    this.price, // 👈 ใส่ price ใน constructor
    this.productAttributes,
  );


  static List<Catalog> samples = [
    Catalog(
      'assets/images/Uniqlo/Cashmere Turtle Neck Sweater.png',
      'Cashmere Turtle Neck Sweater',
      'Premium cashmere sweater with soft and warm texture',
      3999.0,
      [
        ProductAttribute(label: 'Material', value: '100% Cashmere'),
        ProductAttribute(label: 'Fit', value: 'Regular fit', isDynamic: true),
        ProductAttribute(label: 'Season', value: 'Winter'),
        ProductAttribute(label: 'Care', value: 'Hand wash recommended'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Fleece Full-Zip Jacket -Bicolor.png',
      'Fleece Full-Zip Jacket - Bicolor',
      'Lightweight fleece jacket with heat retention',
      1499.0,
      [
        ProductAttribute(label: 'Material', value: 'Polyester'),
        ProductAttribute(label: 'Fit', value: 'Relaxed fit'),
        ProductAttribute(label: 'Feature', value: 'Heat retention'),
        ProductAttribute(label: 'Season', value: 'Fall / Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Oversized Single Breasted Coat.png',
      'Oversized Single Breasted Coat',
      'Modern oversized coat suitable for daily wear',
      1999.0,
      [
        ProductAttribute(label: 'Fit', value: 'Oversized'),
        ProductAttribute(label: 'Style', value: 'Casual / Formal'),
        ProductAttribute(label: 'Season', value: 'Winter'),
      ],
    ),

    Catalog(
      
          'assets/images/Uniqlo/Pocketable UV Protection Parka (NANODESIGN).png',
      'Pocketable UV Protection Parka (NANODESIGN)',
      'Lightweight parka with UV protection and packable design',
      999.0,
      [
        ProductAttribute(label: 'Feature', value: 'UV Protection'),
        ProductAttribute(label: 'Weight', value: 'Lightweight'),
        ProductAttribute(label: 'Packable', value: 'Yes'),
        ProductAttribute(label: 'Season', value: 'Spring / Summer'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/PUFFTECH Parka.png',
      'PUFFTECH Parka',
      'High insulation parka using PUFFTECH technology',
      2999.0,
      [
        ProductAttribute(label: 'Insulation', value: 'PUFFTECH'),
        ProductAttribute(label: 'Warmth', value: 'High'),
        ProductAttribute(label: 'Season', value: 'Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Relaxed Ankle Jeans.png',
      'Relaxed Ankle Jeans',
      'Comfortable relaxed-fit ankle-length jeans',
      899.0,
      [
        ProductAttribute(label: 'Fit', value: 'Relaxed'),
        ProductAttribute(label: 'Length', value: 'Ankle'),
        ProductAttribute(label: 'Material', value: 'Denim'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Relaxed Ankle Jeans2.png',
      'Relaxed Ankle Jeans 2',
      'Relaxed jeans with improved comfort',
      1599.0,
      [
        ProductAttribute(label: 'Fit', value: 'Relaxed'),
        ProductAttribute(label: 'Material', value: 'Denim'),
        ProductAttribute(label: 'Stretch', value: 'Low'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Reversible Parka.png',
      'Reversible Parka',
      'Two-way reversible parka for versatile styling',
      1999.0,
      [
        ProductAttribute(label: 'Feature', value: 'Reversible'),
        ProductAttribute(label: 'Style', value: 'Casual'),
        ProductAttribute(label: 'Season', value: 'Fall / Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Seamless Down Coat.png',
      'Seamless Down Coat',
      'Seamless down coat with superior warmth',
      1999.0,
      [
        ProductAttribute(label: 'Insulation', value: 'Down'),
        ProductAttribute(label: 'Construction', value: 'Seamless'),
        ProductAttribute(label: 'Season', value: 'Winter'),
      ],
    ),

    Catalog(
      
          'assets/images/Uniqlo/Souffle Yarn Crew Neck Sweater - Gradient.png',
      'Souffle Yarn Crew Neck Sweater - Gradient',
      'Soft souffle yarn sweater with gradient color',
      4999.0,
      [
        ProductAttribute(label: 'Material', value: 'Souffle Yarn'),
        ProductAttribute(label: 'Neck', value: 'Crew neck'),
        ProductAttribute(label: 'Season', value: 'Fall / Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Souffle Yarn Crew Neck Sweater.png',
      'Souffle Yarn Crew Neck Sweater',
      'Soft and fluffy crew neck sweater',
      1299.0,
      [
        ProductAttribute(label: 'Material', value: 'Souffle Yarn'),
        ProductAttribute(label: 'Fit', value: 'Regular fit'),
        ProductAttribute(label: 'Season', value: 'Fall / Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Souffle Yarn Half-Zip Sweater.png',
      'Souffle Yarn Half-Zip Sweater',
      'Half-zip sweater with soft souffle yarn',
      1899.0,
      [
        ProductAttribute(label: 'Material', value: 'Souffle Yarn'),
        ProductAttribute(label: 'Neck', value: 'Half-zip'),
        ProductAttribute(label: 'Season', value: 'Fall / Winter'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Sweat Full-Zip Hoodie.png',
      'Sweat Full-Zip Hoodie',
      'Casual sweat hoodie with full-zip design',
      1799.0,
      [
        ProductAttribute(label: 'Material', value: 'Cotton blend'),
        ProductAttribute(label: 'Fit', value: 'Regular fit'),
        ProductAttribute(label: 'Style', value: 'Casual'),
      ],
    ),

    Catalog(
      
          'assets/images/Uniqlo/Washable Milano Ribbed Knitted T-Shirt.png',
      'Washable Milano Ribbed Knitted T-Shirt',
      'Washable knitted T-shirt with ribbed texture',
      2499.0,
      [
        ProductAttribute(label: 'Material', value: 'Milano knit'),
        ProductAttribute(label: 'Feature', value: 'Machine washable'),
        ProductAttribute(label: 'Fit', value: 'Regular fit'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Wide Straight Jeans.png',
      'Wide Straight Jeans',
      'Wide straight jeans with modern silhouette',
      2899.0,
      [
        ProductAttribute(label: 'Fit', value: 'Wide straight'),
        ProductAttribute(label: 'Material', value: 'Denim'),
        ProductAttribute(label: 'Style', value: 'Casual'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Zip Up Short Blouson -Denim.png',
      'Zip Up Short Blouson - Denim',
      'Short denim blouson with zip-up design',
      1999.0,
      [
        ProductAttribute(label: 'Material', value: 'Denim'),
        ProductAttribute(label: 'Length', value: 'Short'),
        ProductAttribute(label: 'Style', value: 'Casual'),
      ],
    ),

    Catalog(
      'assets/images/Uniqlo/Zip_up_Blouson.png',
      'Zip Up Blouson',
      'Lightweight zip-up blouson for everyday wear',
      999.0,
      [
        ProductAttribute(label: 'Style', value: 'Casual'),
        ProductAttribute(label: 'Fit', value: 'Regular fit'),
        ProductAttribute(label: 'Season', value: 'All season'),
      ]
    )
  ];
}