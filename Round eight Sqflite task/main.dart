import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
  
  class HomePage extends StatefulWidget{
    @override
    State<HomePage> createState()=> _HomePageState();
  }
  
class _HomePageState extends State<HomePage>{
  
  final database = DatabaseHelper();
  late List<Map<String, dynamic>> allUsers = [];
  
  @override
  void initState(){
    super.initState();
    getAllUsers();
  }
  
  Future<void> getAllUsers()async{
    final users = await database.getUsers();
    if(!mounted) return;
    setState((){
      allUsers = users;
    });
  }
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade900,
          foregroundColor: Colors.white,
          title: Text("Users info"),
        ),
        body: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SingleChildScrollView(
                scrollDirection:Axis.horizontal,
                child: DataTable(
                  columns: [
                    DataColumn(label: Text("ID")),
                    DataColumn(label: Text("Name")),
                    DataColumn(label: Text("Last Name"))
                  ],
                  rows:allUsers.map((user){
                   return DataRow(
                      cells: [
                        DataCell(Text(user["id"].toString())),
                        DataCell( Text(user['name'].toString())),
                        DataCell( Text(user['lastName'].toString())),
                      ],
                    );
                  }).toList()
                )
              ),
            ]
          ),
        ),
        floatingActionButton: IconButton(
          onPressed: ()async{
            final newUser = await Navigator.push(context, MaterialPageRoute(builder: (context)=> InsertUserPage())
            );
            if(newUser == true){
              getAllUsers();
            }
          },
          icon: Icon(Icons.person_add),
        )
      );
  }
}
  

class DatabaseHelper {
  Database? _database;
  
  Future<Database> get database async{
    if(_database != null) return _database!;
    
    _database = await initDatabase();
    return _database!;
  }
  
  Future<Database> initDatabase()async{
    final path = join(await getDatabasesPath(),'shop.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version)async{
        db.execute("CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT,name TEXT NOT NULL,lastName TEXT NOT NULL)");
      }
    );
  }
  
  Future<int> addUser({required String name,required String lastName})async{
    final db = await database;
    return db.insert('users',{'name': name, 'lastName': lastName});
  }
  
  Future<List<Map<String,dynamic>>> getUsers()async{
    final db = await database;
    return await db.query('users');
  }
}

class InsertUserPage extends StatefulWidget{
  @override
  State<InsertUserPage> createState()=> _InsertUserState();
}

class _InsertUserState extends State<InsertUserPage>{
  final database = DatabaseHelper();
  final _formKey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  TextEditingController lastName = TextEditingController();
  
  Future<void> submitForm()async{
    if(_formKey.currentState!.validate()){
      await database.addUser(name: name.text.trim(),lastName: lastName.text.trim());
    
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("User inserted successfully")) );
    
    Navigator.pop(context,true);
    }
    else{
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Name or Last Name ")));
    }
  }
  
  @override
  void dispose(){
    name.dispose();
    lastName.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: Text("Add New User"),
        leading: Icon(Icons.person_add,size: 28,color: Colors.white),
      ),
      body: Center(
        child: Form( 
          key: _formKey,
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 12,
          children: [
            Text("Add User Information",style: TextStyle(fontSize:28,fontWeight: FontWeight.w800,color: Colors.blue.shade900)),
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue.shade900)
                ),
                labelText: "Your name",
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red)
                ),
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Enter your name";
                }
                if(value.length < 3){
                  return "The name must be at least 3 chars";
                }
                return null;
              },
            ),
            TextFormField(
              controller: lastName,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue.shade900),
                ),
                labelText: "Last name",
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red)
                ),
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Enter your name";
                }
                if(value.length < 3){
                  return "The name must be at least 3 chars";
                }
                return null;
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade900,
                foregroundColor: Colors.white,
              ),
              onPressed: submitForm,
              child: Text("Save")
            ),
          ]
          ),
        ),
      ),
    );
  }
}
