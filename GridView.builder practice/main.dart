import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}
// flutter practice gridview
class MyApp extends StatelessWidget {
  List<Map<String,dynamic>> fruits =[
    {
      "name": "Apple",
      "icon": " 🍎 ",
      "price": 120
    },
    {
      "name": "Pear",
      "icon": " 🍐 ",
      "price": 130
    },
    {
      "name": "Banana",
      "icon": " 🍌 ",
      "price": 200
    },
    {
      "name": "Watermelon",
      "icon": " 🍉 ",
      "price": 100
    },
    {
      "name": "Kiwi",
      "icon": " 🥝 ",
      "price": 150
    },
    {
      "name": "Orange",
      "icon": " 🍊 ",
      "price": 120
    },
    {
      "name": "Pineapple",
      "icon": " 🍍 ",
      "price": 400
    },
    {
      "name": "Grapes",
      "icon": " 🍇 ",
      "price": 70
    },
    {
      "name": "Melon",
      "icon": " 🍈 ",
      "price": 60
    },
    {
      "name": "Peach",
      "icon": " 🍑 ",
      "price": 20
    },
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.cyan.shade900,
          foregroundColor: Colors.white,
          centerTitle: true,
          title: Text("GridView")
        ),
        body: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center, 
            children: [
              Text("GridView builder", style: TextStyle(fontSize: 28, fontWeight:FontWeight.bold)), 
              Expanded(
                child:GridView.builder(
                itemCount: fruits.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10
                ),
                itemBuilder: (context, index){
                  return Card(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Text(fruits[index]['icon'],style: TextStyle(fontSize: 26)),
                          Text(fruits[index]['name'],style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18)),
                          Text("Price: ${fruits[index]['price']}")
                        ]
                      )
                    )
                  );
                }
              )
             )
            ]
          )
        )
      )
    );
  }
}
