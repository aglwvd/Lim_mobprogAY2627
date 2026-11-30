import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<NewsFeedCard> posts = [
    NewsFeedCard(
      userName: 'Aljohn Lim',
      profileImage: 'assets/images/aljohn.jpg',
      postContent: 'Lola ko patay na, Di naging paro paro',
      numOfLikes: 100,
      date: 'October 11',
    ),
    NewsFeedCard(
      userName: 'Gian Lawrence Manzo',
      profileImage: 'assets/images/gian.jpg',
      postContent: 'Mahal ako ng tito ko.',
      numOfLikes: 200,
      hasImage: true,
      imagePath: 'assets/images/titob.jpg',
      date: 'December 2',
    ),
    NewsFeedCard(
      userName: 'Mark Santos',
      postContent: 'Finally finished our Flutter activity!',
      numOfLikes: 75,
      date: 'November 30',
    ),
    NewsFeedCard(
      userName: 'James Cruz',
      postContent: 'Another day, another coding error.',
      numOfLikes: 120,
      date: 'November 29',
      hasImage: true,
    ),
    NewsFeedCard(
      userName: 'John Reyes',
      postContent: 'Good luck sa finals, everyone!',
      numOfLikes: 89,
      date: 'November 28',
    ),
    NewsFeedCard(
      userName: 'Andrea Garcia',
      postContent: 'Sharing my favorite moment today.',
      numOfLikes: 156,
      date: 'November 27',
      hasImage: true,
    ),
    NewsFeedCard(
      userName: 'Sofia Mendoza',
      postContent: 'Coffee muna bago mag-code.',
      numOfLikes: 64,
      date: 'November 26',
    ),
    NewsFeedCard(
      userName: 'Daniel Flores',
      postContent: 'Finally, no errors in my code!',
      numOfLikes: 230,
      date: 'November 25',
    ),
    NewsFeedCard(
      userName: 'Joshua Ramos',
      postContent: 'Weekend vibes!',
      numOfLikes: 95,
      date: 'November 24',
      hasImage: true,
    ),
    NewsFeedCard(
      userName: 'Nicole Rivera',
      postContent: 'One step closer to graduation.',
      numOfLikes: 180,
      date: 'November 23',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return posts[index];
      },
    );
  }
}