import 'package:flutter/material.dart';

void main() {
  runApp(NoteApp());
}
 class NoteApp extends StatelessWidget {
   Locale _locale = Locale("en");
   @override
   Widget build(BuildContext context){
     return MaterialApp(
       locale: _locale,
       supportedLocales: [
         Locale("en"),
         Locale("fa"),
         Locale("ps")
       ],
       localizationDelegates: [
         GlobalMaterialLocalizations.delegate,
         GlobalWidgetsLocalizations.delegate,
         GlobalCupertinoLocalizations.delegate
       ],
       debugShowCheckedModeBanner: false,
       home: HomePage(),
     );
   }
 }
 
class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState()=> _HomePageState();
}
class _HomePageState extends State<HomePage>{
  @override
  Widget build(BuildContext context){
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.cyan.shade700,
        foregroundColor: Colors.white,
        title: Text(l10n.home.title, style: TextStyle(fontWeight: FontWeight.bold))
      ),
      body: Column(
        children: [
          Text(l10n.home.title,style: TextStyle(fontSize: 22) ),
          MaterialButton(
            onPressed: (){},
            child: Text("Save", style: TextStyle(color: Colors.white)),
            color: Colors.cyan.shade700
          ),
        ]
      )
    );
  }
}

{
  "@locale": "en",
  "home": {
    "title": "Home"
  }
}

{
  "@locale": "fa",
  "home": {
    "title": "خانه"
  }
}

{
  "@locale": "ps",
  "home": {
    "title": "کور"
  }
}
