import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Social App UI',
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<String> stories = [
    "You",
    "Loreane Grace",
    "Dianna Collingwood",
    "James mathew",
    "Leana Santos",
    "Liam Santos",
    "Bebo Santos",
  ];

  final List<Map<String, String>> posts = [
    {
      "user": "Alex",
      "image": "https://picsum.photos/500?1",
      "caption": "Enjoying the sunset 🌅"
    },
    {
      "user": "Maria",
      "image": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSoHUUpRJAq5sF1Kt6m3M2lhDVVydZ4zV2dA&s",
      "caption": "Beach vibes 🏖️"
    },
    {
      "user": "John",
      "image": "https://picsum.photos/500?3",
      "caption": "City lights at night ✨"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LOREN", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Icon(Icons.favorite_border),
          SizedBox(width: 16),
          Icon(Icons.send),
          SizedBox(width: 12),
        ],
      ),
      body: ListView(
        children: [
          buildStories(),
          Divider(),
          ...posts.map((post) => buildPost(post)).toList(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  // 🔵 Stories UI
  Widget buildStories() {
    return Container(
      height: 110,
      padding: EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (context, index) {
          return Container(
            width: 80,
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage:
                  NetworkImage("https://picsum.photos/100?random=$index"),
                ),
                SizedBox(height: 6),
                Text(
                  stories[index],
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // 🖼️ Post UI
  Widget buildPost(Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post["image"]!),
          ),
          title: Text(post["user"]!, style: TextStyle(fontWeight: FontWeight.bold)),
          trailing: Icon(Icons.more_vert),
        ),
        Image.network(post["image"]!),
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Icon(Icons.favorite_border),
              SizedBox(width: 16),
              Icon(Icons.comment_outlined),
              SizedBox(width: 16),
              Icon(Icons.send),
              Spacer(),
              Icon(Icons.bookmark_border),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            "${post["user"]} ${post["caption"]}",
            style: TextStyle(fontSize: 14),
          ),
        ),
        SizedBox(height: 12),
      ],
    );
  }
}