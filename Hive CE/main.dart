import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

void main() {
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
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Hive Practice").
          backgroundColor: Colors.cyan.shade700,
          foregroundColor: Colors.white
        ),
        body: Column(
          children: [
            Row(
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
                    final age = box.get("age");
                    print(name);
                    print(age);
                  },
                  color: Colors.cyan.shade700,
                  child: Text("read")
                ),
                MaterialButton(
                  onPressed:()async{
                    final box = Hive.box("test");
                  await  box.delete("age")
                  },
                  color: Colors.cyan.shade700,
                  child: Text("delete")
                ),
              ]
            )
          ]
        )
      )
    );
  }
}
