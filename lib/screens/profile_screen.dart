import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size = MediaQuery.of(context).size;
    String name = "Safvan";
    String personName() {
      return "welcome,$name";
    }

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("profilr tapper")));
                  },
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("assets/news_logo.png"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(personName()),
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.email),
                  SizedBox(width: 10),
                  Expanded(child: Text("safrvan@gmail.com")),
                ],
              ),
            ),
            SizedBox(height: 20),
            Column(
              children: [
                Image.network(
                  "https://cdn.pixabay.com/photo/2024/05/26/10/15/bird-8788491_1280.jpg",
                  height: Size.height * 0.25,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
