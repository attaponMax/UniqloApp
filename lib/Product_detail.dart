import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:receipes/model/product.dart';
import 'package:receipes/model/productAttribute.dart';

class ProductDetail extends StatefulWidget{
  final Catalog catalog;
  ProductDetail({super.key, required this.catalog});
  
  
   
  @override
  State<StatefulWidget> createState() {
    return _ProductDetailState();
  }
}


  class _ProductDetailState extends State<ProductDetail> {
    int sliderVal = 1;

    double get totalPrice {
      return widget.catalog.price * sliderVal;
    }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
      ),
      body: Column(
        children: [
        Image(image: AssetImage(widget.catalog.imgUrl)),
        SizedBox(height: 16.0),
        Text(widget.catalog.imgTitle, 
              style: TextStyle(
                      color: Colors.black,
                      fontSize: 23.0,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Palatino',)
            ),
        SizedBox(height: 16.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(widget.catalog.imgDescription,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18.0,
              fontWeight: FontWeight.w200,
              fontFamily: 'Palatino',
            ),
          ),
        ),

        SizedBox(height: 16.0),
        // 🔥 ราคา
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            '฿${widget.catalog.price.toStringAsFixed(0)} / piece',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        
        const SizedBox(height: 12),

        Divider(
          color: Colors.grey.shade300,
          thickness: 1,
          height: 32,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Product Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: widget.catalog.productAttributes.length,
            itemBuilder: (context, index) {
              final productAttributes = widget.catalog.productAttributes[index];
              // final adjustedQuantity = widget.catalog.productAttributes[index].quantity;
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 8.0,
                ),
                child: Text(
                  '${productAttributes.label } ${productAttributes.value}',
                  style: const TextStyle(fontSize: 16.0),
                ),
                
              );
            },
          ),
        ),

        SizedBox(height: 16.0),

        Text(
          'Net Total: ฿${totalPrice.toStringAsFixed(0)}',
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        Slider(
          min: 1,
          max: 5,
          divisions: 4,
          label: '$sliderVal item(s)',
          value: sliderVal.toDouble(),
          onChanged: (newValue){
              setState(() {
                sliderVal = newValue.round(); 
              });
            },
        ),
        
        const SizedBox(height: 16),
        const Divider(thickness: 1),
        const SizedBox(height: 8),

        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
          ),
          child: Text('Add to Cart'),
        ),

      ]),
      

    );
  }
}
 
