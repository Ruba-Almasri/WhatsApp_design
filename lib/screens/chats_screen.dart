import 'package:code/screens/user_model.dart';
import 'package:flutter/material.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  List<UserModel> users=[
    UserModel(name: "07953740043", message: "مرحبا",time:"2:30",image: "assets/images/Cool cat.jpg" ),
    UserModel(name: "Roaa", message: "have a nice day",time:"5:30",image: "assets/images/download (10).jpg" ),
    UserModel(name: "sara", message: "goodbye",time:"2:10" ,image: "assets/images/download (11).jpg"),
    UserModel(name: "07896949322", message: "sure",time:"9:7",image: "assets/images/download (12).jpg" ),
    UserModel(name: "hala", message: "تمام حبيبتي",time:"11:2",image: "assets/images/download (13).jpg" ),
    UserModel(name: "maha", message: "كيفك؟",time:"12:00",image: "assets/images/download (14).jpg" ),
    UserModel(name: "raghada", message: "بشوفك أن شاءالله",time:"32:00",image: "assets/images/Ghibli ♡.jpg" ),
    UserModel(name: "07759228855", message: "لا ما اتوقع",time:"yesterday",image: "assets/images/images.jpg" ),
    UserModel(name: "lama", message: "حلووو",time:"sunday",image: "assets/images/images (1).jpg" )
    ,UserModel(name: "rasha", message: "لا",time:"wednesday",image: "assets/images/images (2).jpg" ),
    UserModel(name: "Rand", message: "تمام",time:"friday",image: "assets/images/images (3).jpg" )
    ,UserModel(name: "rania", message: "sure",time:"last week",image: "assets/images/Penguin ♦.jpg" )
    ,UserModel(name: "remas", message: "ممتاز",time:"last month",image: "assets/images/♡.jpg" ),






  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Center(
        child: Column(


            children:[
              Container( height: 50,width:380,decoration: BoxDecoration(color: Colors.black12,borderRadius: BorderRadius.circular(30)),
                child: Padding( padding:EdgeInsets.symmetric(horizontal: 20) ,
                  child: Row(children:[ Icon(Icons.search )
                    ,Text("Ask Meta AI or search",style: TextStyle(fontSize: 16,),),

                  ],
                  ),
                ),
              ),
              Padding(padding:EdgeInsets.symmetric(horizontal: 20,vertical: 20) ,
                child: Row(children: [
                  Container(height: 30,width:40,alignment: Alignment.center,decoration: BoxDecoration( border: Border.all(color: Colors.black12),borderRadius: BorderRadius.circular(30)),
                      child: Text("All")),SizedBox(width:10),

                  Container(height: 30,width:70,alignment: Alignment.center,decoration: BoxDecoration( border: Border.all(color: Colors.black12),borderRadius: BorderRadius.circular(30)),
                      child: Text("Unread 1")),
                  SizedBox(width:10),
                  Container(height: 30,width:80,alignment: Alignment.center,decoration: BoxDecoration( border: Border.all(color: Colors.black12),borderRadius: BorderRadius.circular(30)),
                      child: Text("Favourites ")),SizedBox(width:10),
                  Container(height: 30,width:70,alignment: Alignment.center,decoration: BoxDecoration( border: Border.all(color: Colors.black12),borderRadius: BorderRadius.circular(30)),
                      child: Text("Groups 2")),SizedBox(width:10),
                  Container(height: 30,width:40,alignment: Alignment.center,decoration: BoxDecoration( border: Border.all(color: Colors.black12),borderRadius: BorderRadius.circular(30)),
                      child: Text(" + "))
                ],),

              ),

              Expanded(
                child: ListView.builder(

                  itemCount:users.length,
                  itemBuilder:(context,index){
                    Color cardColor = (index == 0)
                        ? Colors.green.shade100
                        : Colors.white;
                    return Card(
                        color: cardColor,
                      child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(users[index].image ?? ""),
                      ),
                      title: Text(users[index].name ?? "hala"),
                      subtitle: Text(users[index].message ?? "Last message"),
                      trailing: Text(users[index].time ?? "12:00 PM"),
                    ),
                    );
                  },
                ),
              )


            ]
        ),



      )






    );
  }
}
