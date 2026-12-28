import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget{
  @override
  State<MyApp> createState()=> _AppState();
}

class _AppState extends State<MyApp>{
  int index =0;
  
  void increment(){
    setState((){
      index++;
    });
  }
  
  void decrement(){
    setState((){
      index--;
    });
  }
  
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.cyan.shade700,
          foregroundColor: Colors.white,
          title: Text("Counter"),
        ),
        body: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(index.toString(), style: TextStyle(fontSize: 30,
                fontWeight: FontWeight.w700,
              )),
              // buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: increment,
                    icon: Icon(Icons.add)
                  ),
                  IconButton(
                    onPressed: decrement,
                    icon: Icon(Icons.remove)
                  )
                ]
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: increment,
                    child: Text("Increase")
                  ),
                  ElevatedButton(
                    onPressed: decrement,
                    child: Text("Decrease")
                  )
                ]
              ),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MaterialButton(
                    onPressed: increment,
                    child: Text("Increase")
                  ),
                  MaterialButton(
                    onPressed: decrement,
                    child: Text("Decrease")
                  )
                ]
              ),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: increment,
                    child: Text("Increase")
                  ),
                  TextButton(
                    onPressed: decrement,
                    child: Text("Decrease")
                  )
                ]
              ),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  OutlinedButton(
                    onPressed: increment,
                    child: Text("Increase")
                  ),
                  OutlinedButton(
                    onPressed: decrement,
                    child: Text("Decrease")
                  )
                ]
              ),
              ElevatedButton(
                onPressed: (){
                  setState((){
                    index =0;
                  });
                },
                child: Text("Reset Counter")
              )
            ]
          )
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: increment,
          child: Icon(Icons.add)
        )
      )
    );
  }
}
