import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState ()=> _AppState();
}

class _AppState extends State<MyApp>{
  int savedAge = 0;
  TextEditingController ageController = TextEditingController();
  
  @override
  void initState(){
    super.initState();
    loadAge();
  }

  Future<void> loadAge()async{
    final SharedPreferences prefs= await SharedPreferences.getInstance();
    setState((){
    savedAge = prefs.getInt("age") ?? 0;
    });
  }

  @override
  void dispose(){
  super.dispose();
  ageController.dispose();
  }
  
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lime.shade900,
          foregroundColor: Colors.white,
          title: Text("Shared Preference Practice")
        ),
        body: Container(
          padding: EdgeInsets.all(12),
          child: Column(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.center,            children: [
              Row(
                spacing:10,
                children:[
                  Expanded(
              child: TextField(
                controller: ageController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(4),),
                  labelText: "Enter your age"
                )
                )
                ),
                MaterialButton(
                  onPressed: ()async{
                    try{
                    final SharedPreferences prefs = await SharedPreferences.getInstance();
                    
                    if(ageController.text.trim().isNotEmpty){
                      int? age = int.tryParse(ageController.text.trim());
                      if(age != null && age >= 0){
                    await prefs.setInt("age",age);
                    setState((){
                    savedAge = age;
                    });
                    }
                    }
                    }catch(e){
                      print("the error is: $e");
                    }
                  },
                  color: Colors.lime.shade900,
                  child: Text("Save",style: TextStyle(color: Colors.white, fontSize: 20))
                )
                ]
              ),
              Text(savedAge.toString(), style: TextStyle(fontSize: 20,)),
            ]
          )
        )
      )
    );
  }
}
