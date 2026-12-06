
import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  final String name;
  final String profileImage;
  final String coverImage;
  final int followers;
  final int following;
  final Color primaryColor;
  final Color lightColor;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.profileImage,
    required this.coverImage,
    required this.followers,
    required this.following,
    required this.primaryColor,
    required this.lightColor,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Image.asset(
          widget.coverImage,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: widget.lightColor,
                backgroundImage: AssetImage(widget.profileImage),
              ),
              const SizedBox(height: 10),
              Text(
                widget.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.followers} Followers • ${widget.following} Following',
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(
                    buttonType: 'elevated',
                    buttonName: 'Follow',
                    fontColor: Colors.white,
                    outlineColor: primaryColor,
                    onPressed: () {},
                  ),
                  const SizedBox(width: 10),
                  CustomButton(
                    buttonType: 'outlined',
                    buttonName: 'Message',
                    fontColor: primaryColor,
                    outlineColor: primaryColor,
                    onPressed: () {},
                  ),
                ],
              ),
              const Divider(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _tabButton('Posts', 0),
                  _tabButton('About', 1),
                  _tabButton('Photos', 2),
                ],
              ),
              const SizedBox(height: 20),
              if (selectedTab == 0)
                Column(
                  children: [
                    NewsFeedCard(
                      userName: widget.name,
                      profileImage: widget.profileImage,
                      postContent: 'Welcome to my profile!',
                      numOfLikes: 120,
                      date: 'December 6',
                    ),
                    NewsFeedCard(
                      userName: widget.name,
                      profileImage: widget.profileImage,
                      postContent: 'Sharing some of my favorite memories!',
                      numOfLikes: 85,
                      date: 'December 5',
                      hasImage: true,
                      imagePath: 'assets/images/photo1.jpg',
                    ),
                  ],
                )
              else if (selectedTab == 1)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Studying Information Technology'),
                    Text('Interested in programming'),
                  ],
                )
              else
                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (final image in [
                      'assets/images/photo1.jpg',
                      'assets/images/photo2.jpg',
                      'assets/images/photo3.jpg',
                    ])
                      Image.asset(image, fit: BoxFit.cover),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tabButton(String label, int index) {
    return TextButton(
      onPressed: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Text(
        label,
        style: TextStyle(
          color: selectedTab == index
              ? widget.primaryColor
              : Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
