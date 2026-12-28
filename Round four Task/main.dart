
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  int index = 0;
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.orange.shade200,
                Colors.orange.shade400,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter
            ),
          ),
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center, 
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Text("HOW TO BURN OFF", style: GoogleFonts.barlowCondensed(fontSize:32, fontWeight: FontWeight.w300, color: Colors.white),),
              Expanded(
                child:Padding(
                  padding: EdgeInsets.all(16),
              child:Card(
                color: Colors.grey.shade100,
                elevation: 10,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:[
                    Image.network("https://static.vecteezy.com/system/resources/previews/050/492/694/non_2x/burger-cartoon-illustration-image-free-vector.jpg",height:80),
                    SizedBox(height: 18),
                    Text("Burger",style: GoogleFonts.kaushanScript(fontSize: 28,fontWeight: FontWeight.w500),),
                    Text("McDonald's Big Mac",style: GoogleFonts.oswald()),
                    SizedBox(height: 18),
                    OutlinedButton(
  onPressed: () {
    // Handle tap
  },
  style: OutlinedButton.styleFrom(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    side: BorderSide(
      color: Colors.orange.shade400
    )
  ),
  child: IntrinsicHeight(
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(
          thickness: 1,
          color: Colors.orange.shade400,
        ),
        Text('560cal',style: TextStyle(color: Colors.orange.shade400)),
      ],
    ),
  ),
),
                    NavigationBar(
                      backgroundColor: Colors.transparent,
                      destinations: [
                        NavigationDestination(
                          icon: Icon(Icons.directions_run),
                          label: "112min"
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.directions_bike),
                          label: "69min"
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.pool),
                          label: "61min"
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.fitness_center),
                          label: "101min"
                        ),
                      ],
                     onDestinationSelected: (index){
                       print("clicked");
                     },
                    )
                  ]
                )
              )
              )
             )
            ]
          )
        ),
        bottomNavigationBar:  NavigationBar(
                      destinations: [
                        NavigationDestination(
                          icon: Icon(Icons.circle_outlined,color: Colors.white),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.lunch_dining_outlined,color: Colors.white),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.icecream_outlined,color: Colors.white),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.send_outlined,color: Colors.white),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.add,color: Colors.white),
                          label:""
                        ),
                      ],
                     onDestinationSelected: (index){
                       print("clicked");
                     },
                     indicatorColor: Colors.white,
                     backgroundColor:Colors.orange.shade400
                    )
      )
    );
  }
}
