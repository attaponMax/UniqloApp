import 'package:flutter/material.dart';
import 'package:receipes/Product_detail.dart';
import 'package:receipes/model/product.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          centerTitle: true,
        ) ,
        
      ),
      home: const MyHomePage(title: 'Uniqlo Shoping'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Container(
          child: ListView.builder(
                  itemCount: Catalog.samples.length,
                 itemBuilder: (BuildContext, int index){
                    return GestureDetector(
                      onTap: () {
                        print('You tapped on ${Catalog.samples[index].imgTitle}');
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                              ProductDetail(catalog: Catalog.samples[index])
                          ),
                        );
                      },
                      child: buildProductCard(Catalog.samples[index]),
                    );
                  },
                )
        ))
    );
  }
Widget buildProductCard(Catalog product){
  return Card(
    elevation: 2.0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.0),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          Image.asset(
            product.imgUrl,
            width: 550,
            height: 300,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 14.0),
          Text(product.imgTitle,
            style: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
            fontFamily: 'Palatino',
          ),
          ),    
        ],
      ),
    ),
    );
 }

}

