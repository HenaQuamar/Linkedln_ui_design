import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:linkding_ui/tablet_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            SizedBox(height: 40),

            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.grey[400],
                    child: Icon(Icons.person, size: 40),
                  ),
                ),
                Positioned(
                 top: 45,
                  right: 215,
                  child: CircleAvatar(
                    backgroundColor: Colors.lightBlue,
                    radius: 12,
                    child: Icon(Icons.add, color: Colors.white, size: 18),
                  ),
                )
              ],
            ),


             Padding(
               padding: const EdgeInsets.only(top: 16,left: 20),
               child: Text("Hena Quamar",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
             ),

            Padding(
              padding: const EdgeInsets.only(left: 19,top: 5),
              child: Text("Student at Edugaon", style: TextStyle(color: Colors.black54)),
            ),
             Padding(
               padding: const EdgeInsets.only(left: 19,top: 5),
               child: Text("Patna, Bihar, India", style: TextStyle(color: Colors.black45)),
             ),

            SizedBox(height: 16),

            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.all(17),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.grey.shade400, style:BorderStyle.solid
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.add, size: 23,color: Colors.blue,),
                  SizedBox(width: 8),
                  Text("Experience",
                      style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.blue)),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Stats
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:  [
                Padding(
                  padding: EdgeInsets.only(right: 150),
                  child: Text("32 profile viewers",
                      style: TextStyle(color: Colors.blue, fontSize: 14)),
                ),
                Padding(
                  padding:  EdgeInsets.only(right: 125,top: 20),
                  child: Text("862 post impressions",
                      style: TextStyle(color: Colors.blue, fontSize: 14)),
                ),
              ],
            ),

            SizedBox(height: 24),

            drawerItem("Puzzle games"),
            drawerItem("Saved posts"),
            drawerItem("Groups"),
            Divider(),

            SizedBox(height: 30),

            ListTile(
              leading: Icon(Icons.workspace_premium, color: Colors.orange),
              title: Text("Try Premium for ₹0",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16),),
              onTap: () {},
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Icon(Icons.message, color: Colors.grey),
          SizedBox(width: 10),
        ],
        title: SizedBox(
            height: 36,
            child: SearchBar(
              hintText: "Search",
              leading: Icon(
                CupertinoIcons.search,
                size: 15,
              ),
              backgroundColor: MaterialStateProperty.all(Colors.white),
              elevation: MaterialStateProperty.all(0),
              shape: MaterialStateProperty.all(RoundedRectangleBorder(
                side: BorderSide(color: Colors.black),
                borderRadius: BorderRadius.circular(20),
              )),
            )),
      ),
      body: ListView(
        children: [
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(top: 10),
                height: 620,
                width: 384,
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 5, top: 10),
                          child: CircleAvatar(
                            radius: 15,
                            backgroundImage: NetworkImage(
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvHnbkXhPR46iJHQK3-n1g_jsjeQurfxSuPQ&s"),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 12, top: 10),
                          child: Text(
                            "priya kumari likes this",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 110, top: 10),
                          child: Icon(
                            Icons.more_vert,
                            color: Colors.black54,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, top: 10),
                          child: Icon(
                            Icons.close,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                    Divider(),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                            "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww"),
                      ),
                      title: Text(
                        "Hena quamar",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      trailing: Padding(
                        padding: const EdgeInsets.only(bottom: 35, left: 15),
                        child: Text(
                          "+Follow",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 17),
                        ),
                      ),
                      subtitle: Text(
                        "Persuing BTech Software engineering",
                        style: TextStyle(fontSize: 12),
                      ),
                      onTap: () {},
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 45, top: 3),
                      child: Text(
                        "Last week, taken the Picture with friends...📷 💫",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  height: 363,
                                  width: 220,
                                  color: Colors.red,
                                  child: Image.asset(
                                    "assets/images/hena.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.all(2),
                                  height: 180,
                                  width: 160,
                                  color: Colors.blue,
                                  child: Image.asset(
                                    "assets/images/hena_1.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.all(2),
                                  height: 180,
                                  width: 160,
                                  color: Colors.blue,
                                  child: Image.asset(
                                    "assets/images/hena_2.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 20,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.thumb_up_off_alt_sharp,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 9,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.comment,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 17,
                                  top: 4,
                                  child: CircleAvatar(
                                      radius: 5,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                          CupertinoIcons.heart_circle_fill,
                                          color: Colors.red,
                                          size: 16)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Amrita Kumari and 494 others",
                              style: TextStyle(
                                  color: Colors.black54, fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "12 comments",
                            style:
                                TextStyle(color: Colors.black54, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Divider(),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30, top: 5),
                          child: IconText(
                              icon: Icons.thumb_up_alt_outlined, label: "Like"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 60, top: 5),
                          child: IconText(
                              icon: Icons.comment_outlined, label: "Comment"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.repeat, label: "Repost"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.send, label: "Send"),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(top: 10),
                height: 580,
                width: 384,
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                            "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww"),
                      ),
                      title: Text(
                        "Nagma khatoon",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      trailing: Padding(
                        padding: const EdgeInsets.only(bottom: 35, left: 15),
                        child: Text(
                          "+Follow",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 17),
                        ),
                      ),
                      subtitle: Text(
                        "Persuing Software engineering",
                        style: TextStyle(fontSize: 12),
                      ),
                      onTap: () {},
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "✨✨Last week, our team took a break from screens...",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  height: 363,
                                  width: 220,
                                  color: Colors.red,
                                  child: Image.asset(
                                    "assets/images/img.png",
                                    fit: BoxFit.cover,
                                  ),
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  margin: EdgeInsets.all(2),
                                  height: 180,
                                  width: 160,
                                  color: Colors.blue,
                                  child: Image.asset(
                                    "assets/images/img.png",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Container(
                                  margin: EdgeInsets.all(2),
                                  height: 180,
                                  width: 160,
                                  color: Colors.blue,
                                  child: Image.asset(
                                    "assets/images/img.png",
                                    fit: BoxFit.cover,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 20,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.thumb_up_off_alt_sharp,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 9,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.comment,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 17,
                                  top: 4,
                                  child: CircleAvatar(
                                      radius: 5,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                          CupertinoIcons.heart_circle_fill,
                                          color: Colors.red,
                                          size: 16)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Amrita Kumari and 494 others",
                              style: TextStyle(
                                  color: Colors.black54, fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "12 comments",
                            style:
                                TextStyle(color: Colors.black54, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Divider(),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30, top: 5),
                          child: IconText(
                              icon: Icons.thumb_up_alt_outlined, label: "Like"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 60, top: 5),
                          child: IconText(
                              icon: Icons.comment_outlined, label: "Comment"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.repeat, label: "Repost"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.send, label: "Send"),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(top: 10),
                height: 550,
                width: 384,
                color: Colors.white,
                child: Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundImage: NetworkImage(
                            "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww"),
                      ),
                      title: Text(
                        "Astha Sharma",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18),
                      ),
                      trailing: Padding(
                        padding: const EdgeInsets.only(bottom: 35, left: 15),
                        child: Text(
                          "+Connect",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 17),
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("HRManeger | Hr LEader | Hiring",
                              style: TextStyle(fontSize: 10)),
                          Text(
                            "3d .🌍",
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      onTap: () {},
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        "hard working in flutter app and plesse you can see the code...🚀💻 ",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  height: 300,
                                  width: 384,
                                  color: Colors.red,
                                  child: Image.asset(
                                    "assets/images/img_10.png",
                                    fit: BoxFit.cover,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 40,
                            height: 20,
                            child: Stack(
                              children: [
                                Positioned(
                                  left: 0,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.thumb_up_off_alt_sharp,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 9,
                                  top: 5,
                                  child: CircleAvatar(
                                      radius: 7,
                                      backgroundColor: Colors.blue,
                                      child: Icon(Icons.comment,
                                          color: Colors.white, size: 10)),
                                ),
                                Positioned(
                                  left: 17,
                                  top: 4,
                                  child: CircleAvatar(
                                      radius: 5,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                          CupertinoIcons.heart_circle_fill,
                                          color: Colors.red,
                                          size: 16)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Amrita Kumari and 494 others",
                              style: TextStyle(
                                  color: Colors.black54, fontSize: 14),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            "12 comments",
                            style:
                                TextStyle(color: Colors.black54, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Divider(),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30, top: 5),
                          child: IconText(
                              icon: Icons.thumb_up_alt_outlined, label: "Like"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 60, top: 5),
                          child: IconText(
                              icon: Icons.comment_outlined, label: "Comment"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.repeat, label: "Repost"),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55, top: 5),
                          child: IconText(icon: Icons.send, label: "Send"),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (value) {
            selectedIndex = value;
            setState(() {});
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          items: [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
                ),
                label: "home"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.group,
                ),
                label: "home"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.add_box_rounded,
                ),
                label: "home"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.notifications,
                ),
                label: "home"),
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.shopping_bag,
                ),
                label: "home"),
          ]),
    );
  }

  Widget drawerItem(String title) {
    return ListTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20)),
      onTap: () {},
    );
  }
}
