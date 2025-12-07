import 'package:flutter/material.dart';
import 'package:receipes/model/catalog.dart';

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
      body: SafeArea(child: Container(
        child: GridView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: Catalog.samples.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 200,   // กว้างสูงสุดต่อ 1 item ถ้าจอใหญ่ก็มีหลายคอลัมน์
                  childAspectRatio: 0.75,    // อัตราส่วนความกว้าง/สูง ปรับตามรูปคุณ
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return buildRecipeCard(Catalog.samples[index]);
                },
              )
      ))
    );
  }
Widget buildRecipeCard(Catalog recipe){
  return Card(
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        Expanded(
          child: Image.asset(
            recipe.imgUrl,
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(recipe.imgTital),
        ),
      ],
    ),
  );
}

}

