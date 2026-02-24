import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<String> stories = [
    "assets/post1.jpg",
    "assets/post2.jpg",
    "assets/post3.jpg",
    "assets/post4.jpg",
    "assets/post5.jpg",
    "assets/post6.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        title: Text("Fakebook"),
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.message)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // STORIES SECTION
            Container(
              height: 110,
              color: Colors.white,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  return storyCard(stories[index]);
                },
              ),
            ),

            SizedBox(height: 10),

            // POSTS
            PostCard(
              name: "Donna Ericka Doneza",
              imagePath: "assets/post1.jpg",
              caption: "Enjoying the beautiful sunset!",
            ),
            PostCard(
              name: "Bella Doneza",
              imagePath: "assets/post2.jpg",
              caption: "Had a great day at the beach!",
            ),
            PostCard(
              name: "Fate Doneza",
              imagePath: "assets/post3.jpg",
              caption: "Cute Dog 🐶",
            ),
          ],
        ),
      ),
    );
  }

  Widget storyCard(String imagePath) {
    return Container(
      margin: EdgeInsets.all(8),
      width: 80,
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage(imagePath),
          ),
          SizedBox(height: 5),
          Text(
            "Story",
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// ================= POST CARD WIDGET =================

class PostCard extends StatefulWidget {
  final String name;
  final String imagePath;
  final String caption;

  PostCard({
    required this.name,
    required this.imagePath,
    required this.caption,
  });

  @override
  _PostCardState createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  int likeCount = 0;
  int commentCount = 5;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage("assets/profile.jpg"),
            ),
            title: Text(
              widget.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("2 hours ago"),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(widget.caption),
          ),
          SizedBox(height: 10),
          Image.asset(widget.imagePath),
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("$likeCount Likes"),
                Text("$commentCount Comments"),
              ],
            ),
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                    isLiked ? likeCount++ : likeCount--;
                  });
                },
                icon: Icon(
                  Icons.thumb_up,
                  color: isLiked ? Colors.blue : Colors.grey,
                ),
                label: Text(
                  "Like",
                  style: TextStyle(
                    color: isLiked ? Colors.blue : Colors.grey,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.comment, color: Colors.grey),
                label: Text("Comment"),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.share, color: Colors.grey),
                label: Text("Share"),
              ),
            ],
          )
        ],
      ),
    );
  }
}