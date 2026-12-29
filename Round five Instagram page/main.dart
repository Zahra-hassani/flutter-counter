import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyTask());
}

class Story{
  String userName;
  String img;
  Story(this.userName,this.img);
}

class Post{
  String imgProfile;
  String name;
  String img;
  Post(this.imgProfile, this.name, this.img);
}

class MyTask extends StatelessWidget {
  final List<Story> stories = [
    Story("mia283","https://thumbs.dreamstime.com/b/cute-cartoon-girl-blonde-tails-school-sailor-uniform-s-anime-style-hand-drawn-vector-illustration-cute-cartoon-girl-140638841.jpg"),
    Story("bahar","https://thumbs.dreamstime.com/b/cute-cartoon-little-smartfon-kawaii-ethereal-d-hd-very-detailed-fairy-light-fairytale-cute-adorable-cartoon-little-girl-phone-289783961.jpg"),
    Story("hgk 68","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJqh35Unh5QRyCnXbty4oVAQrkJygf8giHlNDuOBGS7w&s=10"),
    Story("kim@f","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf2as7W78SiVmzwTiV-_jcEq-aah1Qh8oSYYj8JB4bHw&s=10"),
    Story("sara456","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIXoSigMJtm8DWTfulnYTZqprergOt1ugqd9n46fz4xg&s=10")
  ];
  final List<Post> posts = [
    Post("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTijP8rvUrw4XnLG-b9z1X6rosxsEGHT5JcEHYm7D2fBg&s=10","sara_sarwar","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIh7jJn6VeZNNg7-C05mlkhGHNb5PJyDEXGFTFkODuKazKt5cfuxbTVkI&s=10"),
    Post("https://static.vecteezy.com/system/resources/thumbnails/007/139/236/small_2x/portrait-of-a-romantic-girl-photo.jpg","kyia_keyaks","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-BwlxFyvBTMqN2oD76h6aO2UenBoiQQ8hgyOfsl3OvcniTSP6Y0HCX56h&s=10"),
    Post("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaXkGtY7nQ0k2Ooo_4ReN_TRx55bVXUc3UCwNQzmV_0w&s","little_princess","https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVtS1wFDf8W8mjrTRcwOkw49NViD3ELVJRV7aByOAx-NCCi_78HPk4QIE&s=10"),
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text("Instagram",style: GoogleFonts.lobsterTwo(fontSize: 27,fontWeight: FontWeight.w400)),
          actions: [
            Icon(Icons.add_box_outlined),
            Icon(Icons.favorite_border),
            Icon(Icons.chat_bubble_outline)
          ]
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment:MainAxisAlignment.center, 
            children: [
              Expanded(
                flex:2,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: stories.length,
                  itemBuilder: (context,index){
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 8,
                        children: [
ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Image.network(stories[index].img,fit:BoxFit.cover,height:70,width: 70)
                            
                          ),
                          Text(stories[index].userName,style: TextStyle(fontWeight: FontWeight.w200))
                        ]
                      )
                    );
                  }
                ),
              ),
              Expanded(
                flex: 6,
                child: ListView.builder(
                  itemCount:posts.length ,
                  itemBuilder: (context,index){
                    return Container(
                      width: double.infinity,
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              radius: 50,
                              backgroundImage: NetworkImage(posts[index].imgProfile)
                            ),
                            title: Text(posts[index].name,style: TextStyle(fontWeight: FontWeight.w300)),
                            trailing: Icon(Icons.more_horiz),
                          ),
                          Image.network(posts[index].img,height: 400,fit: BoxFit.cover,width: double.infinity),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical:9),
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  spacing:8,
                                  children: [
                                    Icon(Icons.favorite_border),
                                    Icon(Icons.chat_bubble_outline_rounded),
                                    Icon(Icons.send_outlined)
                                  ]
                                ),
                                Icon(Icons.bookmark_outline)
                              ]
                            )
                          )
                        ]
                      )
                    );
                  }
                )
              )
            ]
          )
        ),
        bottomNavigationBar: NavigationBar(
                      destinations: [
                        NavigationDestination(
                          icon: Icon(Icons.home_outlined),
                          selectedIcon:Icon(Icons.home),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.search),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.movie_outlined),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.shopping_bag_outlined),
                          label:""
                        ),
                        NavigationDestination(
                          icon: Icon(Icons.account_circle_outlined),
                          label:""
                        ),
                      ],
                     onDestinationSelected: (index){
                       print("clicked");
                     },
                     indicatorColor: Colors.white,
                     backgroundColor: Colors.white
                    )
      )
    );
  }
}
 
