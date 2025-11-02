import 'package:flutter/material.dart';

class LinkedInPostUI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LinkedIn UI"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView(
        children: [
          // Profile Header
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage("assets/profile.jpg"),
            ),
            title: Text("Aastha Sharma"),
            subtitle: Text("HR Manager · 3d"),

          ),

          // Post Text


          // Post Images Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(6, (index) {
                return Container(
                  color: Colors.grey[300],
                  child: Image.asset(
                    "assets/img${index + 1}.jpg",
                    fit: BoxFit.cover,
                  ),
                );
              }),
            ),
          ),

          SizedBox(height: 10),

          // Like & Comment Summary

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconText(icon: Icons.thumb_up_alt_outlined, label: "Like"),
                IconText(icon: Icons.comment_outlined, label: "Comment"),
                IconText(icon: Icons.repeat, label: "Repost"),
                IconText(icon: Icons.send, label: "Send"),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.black,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "My Network"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Post"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifications"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Jobs"),
        ],
      ),
    );
  }
}

class IconText extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconText({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
