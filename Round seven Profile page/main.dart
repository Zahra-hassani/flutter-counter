import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back,color: Colors.grey),
          actions: [
            Icon(Icons.menu,color: Colors.grey)
          ]
        ),
        body: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 12,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROZJShqWD5UkWfs80UZM02KLSxWuhjEnzZuAmWbVHGFeRKWJYhcOT3buBh&s=10",height:90,width: 90,fit: BoxFit.cover),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 9,
                children: [
                  const Icon(Icons.facebook, color: Colors.blue), // Built-in Material icon
    _socialBadge('G+', Colors.red),
    _socialBadge('X', Colors.cyan),
    _socialBadge('in', Colors.cyan.shade700),
                ]
              ),
              Column(   mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Thomas Shelby",style: TextStyle(fontSize:28, fontWeight: FontWeight.w700)),
                  Text("@peackyBinders",style: TextStyle(fontSize: 14))
                ]
              ),
              SizedBox(
                width: double.infinity,
              child:Text("Master manipulator, deal-maker and entrepreneur", style: TextStyle(fontSize: 17),textAlign: TextAlign.center)
            ),
              Expanded(
                child: ListView(
                  children: [
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.privacy_tip),
                      title: Text("Privacy"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.timer_outlined),
                      title: Text("Purchase History"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.help_outlined),
                      title: Text("Help & Support"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.settings),
                      title: Text("Settings"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.add_reaction),
                      title: Text("Invite a friend"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                    ListTile(
                      tileColor: Colors.grey.shade100,
                      leading: Icon(Icons.logout),
                      title: Text("Logout"),
                      trailing: Icon(Icons.chevron_right_outlined, color: Colors.grey)
                    ),
                  ]
                )
              ),
            ]
          )
        )
      )
    );
  }
}

Widget _socialBadge(String label, Color color) {
  return CircleAvatar(
    radius: 12,
    backgroundColor: color,
    child: Text(
      label,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
