import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox("test");
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState()=> _AppState();
}

class _AppState extends State<MyApp>{
  String userName = "";
  String age = "";
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Hive Practice"),
          backgroundColor: Colors.cyan.shade700,
          foregroundColor: Colors.white
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MaterialButton(
                  onPressed:()async{
                    final box = Hive.box("test");
                    await box.put("name","Ahmad");
                    await box.put("age",23);
                    },
                  color: Colors.cyan.shade700,
                  child: Text("write")
                ),
                MaterialButton(
                  onPressed:()async{
                    final box = Hive.box("test");
                    final name = box.get("name");
                    final Uage = box.get("age");
                    setState((){
                    userName = name;
                    age = Uage;
                    });
                    print(name);
                    print(Uage);
                  },
                  color: Colors.cyan.shade700,
                  child: Text("read")
                ),
                MaterialButton(
                  onPressed:()async{
                    final box = Hive.box("test");
                  await  box.delete("age");
                  },
                  color: Colors.cyan.shade700,
                  child: Text("delete")
                ),
              ]
            ),
            Text(userName, style: TextStyle(fontSize: 20) ),
            Text(age.toString(), style: TextStyle( fontSize:20))
          ]
        )
      )
    );
  }
}
