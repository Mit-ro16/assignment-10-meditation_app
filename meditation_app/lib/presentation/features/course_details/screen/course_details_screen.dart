import 'package:flutter/material.dart';

class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({Key? key}) : super(key: key);

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "assets/images/happy_morning.png", 
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.favorite_border),
                        ),
                        const SizedBox(height: 10),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Icon(Icons.download),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              
              Text(
                "Happy Morning",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "COURSE",
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 12),
              Text(
                "Ease the mind into a restful night’s sleep with these deep, ambient tones.",
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),

              const SizedBox(height: 16),

              
              Row(
                children: [
                  Icon(Icons.favorite, color: Colors.pink),
                  const SizedBox(width: 4),
                  Text("24,234 Favorites"),
                  const SizedBox(width: 20),
                  Icon(Icons.headphones, color: Colors.blue),
                  const SizedBox(width: 4),
                  Text("34,234 Listening"),
                ],
              ),

              const SizedBox(height: 20),

              
              Text(
                "Pick a Narrator",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),

              TabBar(
                controller: tabController,
                indicatorColor: Colors.blue,
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: "MALE VOICE"),
                  Tab(text: "FEMALE VOICE"),
                ],
              ),

              const SizedBox(height: 20),

              
              buildAudioItem("Focus Attention", "10 MIN", true),
              buildAudioItem("Body Scan", "5 MIN", false),
              buildAudioItem("Making Happiness", "3 MIN", false),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildAudioItem(String title, String duration, bool isPlaying) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: isPlaying ? Colors.blue : Colors.grey[300],
        child: Icon(
          isPlaying ? Icons.play_arrow : Icons.play_circle_outline,
          color: isPlaying ? Colors.white : Colors.black,
        ),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(duration),
      onTap: () {},
    );
  }
}
