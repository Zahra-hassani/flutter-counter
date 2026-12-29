import 'package:flutter/material.dart';
 
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String,dynamic>> buttons = [
    {
      "content":"C",
      "type":"clear"
    },
     {
      "content":"()",
      "type":"operator"
    },
     {
      "content":"%",
      "type":"operator"
    },
     {
      "content":"÷",
      "type":"operator"
    },
     {
      "content":"7",
      "type":"number"
    },
     {
      "content":"8",
      "type":"number"
    },
     {
      "content":"9",
      "type":"number"
    },
     {
      "content":"×",
      "type":"operator"
    },
     {
      "content":"4",
      "type":"number"
    },
     {
      "content":"5",
      "type":"number"
    },
     {
      "content":"6",
      "type":"number"
    },
     {
      "content":"-",
      "type":"operator"
    },
     {
      "content":"1",
      "type":"number"
    },
     {
      "content":"2",
      "type":"number"
    },
     {
      "content":"3",
      "type":"number"
    },
     {
      "content":"+",
      "type":"operator"
    },
     {
      "content":"+/-",
      "type":"number"
    },
     {
      "content":"0",
      "type":"number"
    },
     {
      "content":".",
      "type":"number"
    },
     {
      "content":"=",
      "type":"equal"
    },
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center, 
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  height: double.infinity,
                  width: double.infinity,
                )
              ),
              Divider(),
              Expanded(
                flex: 7,
                child: GridView.builder(
                  itemCount: buttons.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 5
                  ),
                  itemBuilder: (context,index){
                    return MaterialButton(
                      onPressed: (){},
                      elevation:0,
                      highlightElevation: 0,
                      padding: EdgeInsets.zero,
                      minWidth: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),                      child: Text(buttons[index]["content"],style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22,
                      color: buttons[index]["type"] == "clear"?Colors.red.shade500:buttons[index]["type"] == "operator"?Colors.purple.shade500:buttons[index]["type"] == "number"? Colors.blue.shade500:Colors.white
                      )),
                      //color: baseColor.withValues(alpha: 0.6),
                     color: (buttons[index]["type"] == "clear"? Colors.red.shade100: buttons[index]["type"] == "operator"? Colors.purple.shade100: buttons[index]["type"] == "number"? Colors.blue.shade100: Colors.purple.shade500).withValues(alpha: 0.6)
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
  
