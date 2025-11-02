
import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 40),

          // Profile avatar
          Stack(
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 40),
              ),
              Positioned(
                bottom: 0,
                right: 4,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 12,
                  child: Icon(Icons.add, color: Colors.blue, size: 18),
                ),
              )
            ],
          ),

       SizedBox(height: 16),


          Text("Hena Quamar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
           Text("Student at Edugaon",
              style: TextStyle(color: Colors.black54)),
          Text("Patna, Bihar, India",
              style: TextStyle(color: Colors.black45)),

         SizedBox(height: 16),


          Container(
            padding:  EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(8),
            ),
            child:  Row(
              children: [
                Icon(Icons.add, size: 18),
                SizedBox(width: 8),
                Text("Experience", style: TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),

           SizedBox(height: 16),

          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Text("32 profile viewers",
                  style: TextStyle(color: Colors.blue, fontSize: 14)),
              Text("862 post impressions",
                  style: TextStyle(color: Colors.blue, fontSize: 14)),
            ],
          ),

           SizedBox(height: 24),


          drawerItem("Puzzle games"),
          drawerItem("Saved posts"),
          drawerItem("Groups"),

          const SizedBox(height: 30),


          ListTile(
            leading: Icon(Icons.workspace_premium, color: Colors.orange),
            title: Text("Try Premium for ₹0"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget drawerItem(String title) {
    return ListTile(
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {},
    );
  }
}
