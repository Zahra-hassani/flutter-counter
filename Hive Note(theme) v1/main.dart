import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context)=> ThemeProvider(),
      child: NoteApp(),
    )
  );
}

ThemeData lightMode = ThemeData(
  colorScheme: ColorScheme.light(
    surface: Colors.cyan.shade700,
    primary: Colors.grey.shade100,
    secondary: Colors.grey.shade300,
    inversePrimary: Colors.white,
  )
);

ThemeData darkMode = ThemeData(
  colorScheme: ColorScheme.dark(
    surface: Colors.cyan.shade700,
    primary: Colors.grey.shade800,
    secondary: Colors.grey.shade400,
    inversePrimary: Colors.white,
  )
);

class ThemeProvider extends ChangeNotifier{
   ThemeData _themeData = lightMode;
   
   // getter
   ThemeData get themeData => _themeData;
   
   // check the current mode
   bool get isDark => _themeData == darkMode;
   
   // setter
   set themeData(themeData){
     _themeData = themeData;
     notifyListeners();
   }
   
   // changing theme
   void toggleTheme(){
     if(_themeData == lightMode){
       _themeData = darkMode;
     }
     else{
       _themeData = lightMode;
     }
     notifyListeners();
   }
}

class NoteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: HomePage()
    );
  }
}


class HomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade700,
        foregroundColor: Colors.white,
        title: Text("Note", style: TextStyle(fontWeight: FontWeight.bold) )
      ),
      body: Container(
        color: Theme.of(context).colorScheme.primary,
        padding: EdgeInsets.all(12),
        child:Center(
        child: Text("Welcome to Home Page", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold) )
        ),
      ),
      drawer: Drawer(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.description, size: 35, color: Colors.cyan.shade700),
                  Text("Note App",style: TextStyle(color: Colors.cyan.shade700, fontWeight: FontWeight.w600, fontSize: 25))
                ]
              )
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.cyan.shade700),
              title: Text("Home"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));
              }
            ),
            ListTile(
              leading: Icon(Icons.settings,  color: Colors.cyan.shade700),
              title: Text("Settings"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SettingsScreen()));
              }
            )
          ]
        )
      )
    );
  }
}

class SettingsScreen extends StatefulWidget{
  @override
  State<SettingsScreen> createState()=> _SettingsState();
}

class _SettingsState extends State<SettingsScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade700,
        foregroundColor: Colors.white,
        title: Text("Settings", style: TextStyle(fontWeight: FontWeight.w700))
      ),
      body: Container(
        color: Theme.of(context).colorScheme.primary,
  padding: EdgeInsets.all(12),
  child: Column(
    children: [
      SwitchListTile(
        title: Text("Dark Mode"),
        value: Provider.of<ThemeProvider>(context).isDark,
        onChanged: (value) =>
            Provider.of<ThemeProvider>(context, listen: false).toggleTheme(),
      ),
    ],
  ),
),
drawer: Drawer(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.description, size: 35, color: Colors.cyan.shade700),
                  Text("Note App",style: TextStyle(color: Colors.cyan.shade700, fontWeight: FontWeight.w600, fontSize: 25))
                ]
              )
            ),
            ListTile(
              leading: Icon(Icons.home, color: Colors.cyan.shade700),
              title: Text("Home"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));
              }
            ),
            ListTile(
              leading: Icon(Icons.settings,  color: Colors.cyan.shade700),
              title: Text("Settings"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> SettingsScreen()));
              }
            )
          ]
        )
      )
    );
  }
}
