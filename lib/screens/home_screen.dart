import 'package:flutter/material.dart';
import '../widgets/story_widget.dart';
import '../widgets/post_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // Facebook Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    const Text(
                      'facebook',
                      style: TextStyle(
                        color: Color(0xFF1877F2),
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    headerIcon(Icons.add),
                    const SizedBox(width: 12),
                    headerIcon(Icons.search),
                    const SizedBox(width: 12),
                    headerIcon(Icons.message),
                  ],
                ),
              ),

              // Navigation Bar
              SizedBox(
                height: 39,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    navIcon(Icons.home_filled),
                    navIcon(Icons.ondemand_video),
                    navIcon(Icons.people_alt_outlined),
                    navIcon(Icons.notifications_none),
                    navIcon(Icons.menu),
                  ],
                ),
              ),

              const Divider(
                thickness: 1,
                color: Color(0xFF898F9C),
              ),

              // Create Post
              Padding(
                padding: const EdgeInsets.all(11),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 21,
                      backgroundImage: AssetImage(
                        'assets/profile1.png',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 43,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 12),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFF898F9C),
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Text(
                          "What's in Your Mind?",
                          style: TextStyle(
                            color: Color(0xFF898F9C),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.photo_library_outlined,
                      color: Colors.green,
                      size: 25,
                    ),
                  ],
                ),
              ),

              const Divider(
                thickness: 2,
                color: Color(0xFF898F9C),
              ),

              // Stories
              SizedBox(
                height: 194,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 11),
                  children: const [
                    StoryWidget(
                      image: 'assets/story1.png',
                      title: 'Create a Story',
                      isFirst: true,
                    ),
                    StoryWidget(
                      image: 'assets/story2.png',
                      title: 'Story 2',
                    ),
                    StoryWidget(
                      image: 'assets/story3.png',
                      title: 'Story 3',
                    ),
                    StoryWidget(
                      image: 'assets/story4.png',
                      title: 'Story 4',
                    ),
                  ],
                ),
              ),

              const Divider(
                thickness: 2,
                color: Color(0xFF898F9C),
              ),

              // First Post
              const PostWidget(
                name: 'Route',
                profileImage: 'assets/logo2.png',
                postImage: 'assets/post1.png',
                description: 'Hello Route',
              ),

              const PostWidget(
                name: 'User Two',
                profileImage: 'assets/profile2.png',
                postImage: 'assets/post2.png',
                description: 'Have a nice day!',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget headerIcon(IconData icon) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: const Color(0xFFE4E6EB),
      child: Icon(
        icon,
        color: Colors.black,
        size: 22,
      ),
    );
  }

  Widget navIcon(IconData icon) {
    return Icon(
      icon,
      color: const Color(0xFF1877F2),
      size: 24,
    );
  }
}