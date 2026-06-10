import 'package:flutter/material.dart';
import 'package:fluttermodule3/extra.dart';
import 'package:fluttermodule3/extra2.dart';
import 'package:fluttermodule3/sessions/session1/IconReplacementScreen.dart';
import 'package:fluttermodule3/sessions/session1/WidgetOrderScreen.dart';
import 'package:fluttermodule3/sessions/session1/WidgetTreeScreen.dart';
import 'package:fluttermodule3/sessions/session1/user_greeting.dart';
import 'package:fluttermodule3/sessions/session2/ProductCardScreen.dart';
import 'package:fluttermodule3/sessions/session2/follower_count_widget.dart';
import 'package:fluttermodule3/sessions/session2/song_title_card.dart';
import 'package:fluttermodule3/sessions/session2/song_title_card_stateful.dart';
import 'package:fluttermodule3/sessions/session3/insta_profile.dart';
import 'package:fluttermodule3/sessions/session4/flipkart_product_card.dart';
import 'package:fluttermodule3/sessions/session4/my_simple_row.dart';
import 'package:fluttermodule3/sessions/session4/spotify_playlist_card.dart';
import 'package:fluttermodule3/sessions/session4/zomato_menu_bar.dart';
import 'package:fluttermodule3/sessions/session5/song_info_screen.dart';
import 'package:fluttermodule3/sessions/session6/favorite_product_card.dart';
import 'package:fluttermodule3/sessions/session6/like_button.dart';
import 'package:fluttermodule3/sessions/session6/playlist_voting.dart';
import 'package:fluttermodule3/sessions/session6/rating_bar.dart';
import 'package:fluttermodule3/sessions/session7/chat_bubble.dart';
import 'package:fluttermodule3/sessions/session7/profile_tabs.dart';
import 'package:fluttermodule3/sessions/session7/responsive_grid.dart';
import 'package:fluttermodule3/sessions/session7/restaurant_card.dart';
import 'package:fluttermodule3/sessions/session8/MusicThemeScreen.dart';
import 'package:fluttermodule3/sessions/session8/song_tile.dart';import 'package:fluttermodule3/sessions/session9/AppButtonScreen.dart';
import 'package:fluttermodule3/sessions/session9/OfferBannerScreen.dart';
import 'package:fluttermodule3/sessions/session9/PlaylistCardScreen.dart';
import 'package:fluttermodule3/sessions/session9/restaurant_card.dart' hide RestaurantCard;
import 'package:fluttermodule3/task1/task1Dashboard.dart';
import 'package:fluttermodule3/task10/task10Dashboard.dart';
import 'package:fluttermodule3/task11/task11Dashboard.dart';
import 'package:fluttermodule3/task12/task12Dashboard.dart';
import 'package:fluttermodule3/task13/task13Dashboard.dart';
import 'package:fluttermodule3/task14/task14Dashboard.dart';
import 'package:fluttermodule3/task15/task15Dashboard.dart';
import 'package:fluttermodule3/task16/task16Dashboard.dart';
import 'package:fluttermodule3/task17/task17Dashboard.dart';
import 'package:fluttermodule3/task18/task18Dashboard.dart';
import 'package:fluttermodule3/task19/task19Dashboard.dart';
import 'package:fluttermodule3/task2/task2Dashboard.dart';
import 'package:fluttermodule3/task20/task20Dashboard.dart';
import 'package:fluttermodule3/task21/task21Dashboard.dart';
import 'package:fluttermodule3/task22/task22Dashboard.dart';
import 'package:fluttermodule3/task23/task23Dashboard.dart';
import 'package:fluttermodule3/task24/task24Dashboard.dart';
import 'package:fluttermodule3/task25/task25Dashboard.dart';
import 'package:fluttermodule3/task26/task26Dashboard.dart';
import 'package:fluttermodule3/task27/task27Dashboard.dart';
import 'package:fluttermodule3/task28/task28Dashboard.dart';
import 'package:fluttermodule3/task29/task29Dashboard.dart';
import 'package:fluttermodule3/task3/task3Dashboard.dart';
import 'package:fluttermodule3/task30/task30Dashboard.dart';
import 'package:fluttermodule3/task31/task31Dashboard.dart';
import 'package:fluttermodule3/task32/task32Dashboard.dart';
import 'package:fluttermodule3/task33/task33Dashboard.dart';
import 'package:fluttermodule3/task34/task34Dashboard.dart';
import 'package:fluttermodule3/task35/task35Dashboard.dart';
import 'package:fluttermodule3/task36/task36Dashboard.dart';
import 'package:fluttermodule3/task37/task37Dashboard.dart';
import 'package:fluttermodule3/task38/task38Dashboard.dart';
import 'package:fluttermodule3/task39/task39Dashboard.dart';
import 'package:fluttermodule3/task4/loginScreen.dart';
import 'package:fluttermodule3/task40/task40Dashboard.dart';
import 'package:fluttermodule3/task41/task41Dashboard.dart';
import 'package:fluttermodule3/task42/task42Dashboard.dart';
import 'package:fluttermodule3/task43/task43Dashboard.dart';
import 'package:fluttermodule3/task44/task44Dashboard.dart';
import 'package:fluttermodule3/task5/task5Dashboard.dart';
import 'package:fluttermodule3/task6/task6Dashboard.dart';
import 'package:fluttermodule3/task7/task7Dashboard.dart';
import 'package:fluttermodule3/task8/task8Dashboard.dart';
import 'package:fluttermodule3/task9/task9Dashboard.dart';

import 'CustomButtonDashboard.dart';
import 'ProductCatalogDashboard.dart';
import 'ProfileScreenDashboard.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Session 1 - User Greeting',
      'screen': const UserGreeting(),
    },
    {
      'title': 'Session 1 - Icon Replacement',
      'screen': const IconReplacementScreen(),
    },
    {
      'title': 'Session 1 - Widget Order',
      'screen': const WidgetOrderScreen(),
    },
    {
      'title': 'Session 1 - Widget Tree',
      'screen': const WidgetTreeScreen(),
    },

    {
      'title': 'Session 2 - Song Title Card',
      'screen': const SongTitleCard(),
    },
    {
      'title': 'Session 2 - Product Card',
      'screen': const ProductCardScreen(),
    },
    {
      'title': 'Session 2 - Like Song Card',
      'screen': const SongTitleCardStateful(),
    },
    {
      'title': 'Session 2 - Follower Counter',
      'screen': const FollowerCountWidget(),
    },

    {
      'title': 'Session 3 - Insta Profile',
      'screen': const InstaProfile(),
    },

    {
      'title': 'Session 4 - Simple Row',
      'screen': const MySimpleRow(),
    },
    {
      'title': 'Session 4 - Zomato Menu',
      'screen': const ZomatoMenuScreen(),
    },
    {
      'title': 'Session 4 - Flipkart Product Card',
      'screen': const FlipkartProductCardScreen(),
    },
    {
      'title': 'Session 4 - Spotify Playlist',
      'screen': const SpotifyPlaylistScreen(),
    },

    {
      'title': 'Session 5 - Song Info Screen',
      'screen': const SongInfoScreen(),
    },

    {
      'title': 'Session 6 - Like Button',
      'screen': const LikeButton(),
    },
    {
      'title': 'Session 6 - Playlist Voting',
      'screen': const PlaylistVotingScreen(),
    },
    {
      'title': 'Session 6 - Favorite Product',
      'screen': const FavoriteProductScreen(),
    },
    {
      'title': 'Session 6 - Rating Bar',
      'screen': const RatingBarWidget(),
    },

    {
      'title': 'Session 7 - Restaurant Card',
      'screen': const RestaurantCard(),
    },
    {
      'title': 'Session 7 - Profile Tabs',
      'screen': const ProfileTabsScreen(),
    },
    {
      'title': 'Session 7 - Responsive Grid',
      'screen': const ResponsiveGridScreen(),
    },
    {
      'title': 'Session 7 - Chat Bubble',
      'screen': const ChatBubbleScreen(),
    },

    {
      'title': 'Session 8 - Music Theme',
      'screen': const MusicThemeScreen(),
    },
    {
      'title': 'Session 8 - Song Tile',
      'screen': const SongTile(
        songName: 'New',
      ),
    },
    {
    'title': 'Session 9 - Playlist Card',
    'screen': const PlaylistCardScreen(),
    },
    {
      'title': 'Session 9 - Restaurant List',
      'screen': const RestaurantListScreen(),
    },
    {
    'title': 'Session 9 - Offer Banner',
    'screen': const OfferBannerScreen(),
    },
    {
    'title': 'Session 9 - App Button',
    'screen': const AppButtonScreen(),
    },
    {
      'title': 'Task 1',
      'screen': const Task1dashboard(), 
    },
    {
      'title': 'Task 2',
      'screen': Task2dashboard(), 
    },
    {
      'title': 'Task 3',
      'screen': const Task3dashboard(), 
    },
    {
      'title': 'Task 4',
      'screen': const Loginscreen(),
    },
    {
      'title': 'Task 5',
      'screen': const Task5dashboard(),
    },
    {
      'title': 'Task 6',
      'screen': const Task6dashboard(),
    },
    {
      'title': 'Task 7',
      'screen': const Task7dashboard(), 
    },
    {
      'title': 'Task 8',
      'screen': Task8dashboard(), 
    },
    {
      'title': 'Task 9',
      'screen': const Task9dashboard(), 
    },
    {
      'title': 'Task 10',
      'screen': const Task10dashboard(),
    },
    {
      'title': 'Task 11',
      'screen': const Task11dashboard(),
    },
    {
      'title': 'Task 12',
      'screen': const Task12dashboard(),
    },
    {
      'title': 'Task 13',
      'screen': const Task13dashboard(), 
    },
    {
      'title': 'Task 14',
      'screen': Task14dashboard(), 
    },
    {
      'title': 'Task 15',
      'screen': const Task15dashboard(), 
    },
    {
      'title': 'Task 16',
      'screen': const Task16dashboard(),
    },
    {
      'title': 'Task 17',
      'screen': const Task17dashboard(),
    },
    {
      'title': 'Task 18',
      'screen': const Task18dashboard(),
    },
    {
      'title': 'Task 19',
      'screen': const Task19dashboard(), 
    },
    {
      'title': 'Task 20',
      'screen': Task20dashboard(), 
    },
    {
      'title': 'Task 21',
      'screen': const Task21dashboard(),
    },
    {
      'title': 'Task 22',
      'screen': const Task22dashboard(),
    },
    {
      'title': 'Task 23',
      'screen': const Task23dashboard(),
    },
    {
      'title': 'Task 24',
      'screen': const Task24dashboard(),
    },
    {
      'title': 'Task 25',
      'screen': Task25dashboard(),
    },
    {
      'title': 'Task 26',
      'screen': const Task26dashboard(),
    },
    {
      'title': 'Task 27',
      'screen': const Task27dashboard(),
    },
    {
      'title': 'Task 28',
      'screen': const Task28dashboard(),
    },
    {
      'title': 'Task 29',
      'screen': const Task29dashboard(),
    },
    {
      'title': 'Task 30',
      'screen': Task30dashboard(),
    },
    {
      'title': 'Task 31',
      'screen': const Task31dashboard(),
    },
    {
      'title': 'Task 32',
      'screen': const Task32dashboard(),
    },
    {
      'title': 'Task 33',
      'screen': const Task33dashboard(),
    },
    {
      'title': 'Task 34',
      'screen': const Task34dashboard(),
    },
    {
      'title': 'Task 35',
      'screen': Task35dashboard(),
    },
    {
      'title': 'Task 36',
      'screen': const Task36dashboard(),
    },
    {
      'title': 'Task 37',
      'screen': const Task37dashboard(),
    },
    {
      'title': 'Task 38',
      'screen': const Task38dashboard(),
    },
    {
      'title': 'Task 39',
      'screen': const Task39dashboard(),
    },
    {
      'title': 'Task 40',
      'screen': Task40dashboard(),
    },
    {
      'title': 'Task 41',
      'screen': const Task41dashboard(),
    },
    {
      'title': 'Task 42',
      'screen': const Task42dashboard(),
    },
    {
      'title': 'Task 43',
      'screen': const Task43dashboard(),
    },
    {
      'title': 'Task 44',
      'screen': const Task44dashboard(),
    },
    {
      'title': 'ProfileScreenDashboard',
      'screen': const ProfileScreenDashboard(),
    },
    {
      'title': 'ProductCatalogDashboard',
      'screen': const ProductCatalogDashboard(),
    },
    {
      'title': 'CustomButtonDashboard',
      'screen': const CustomButtonDashboard(),
    },
    {
      'title': 'Extra',
      'screen': const Extra(),
    },
    {
      'title': 'Extra2',
      'screen': const Extra2(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Navigation Grid")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          // Displays exactly 3 items per row
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.2,
          ),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];

            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4),
              ),
              onPressed: () {
                // Navigates directly to the specific dashboard linked to this item
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => task['screen']),
                );
              },
              child: Text(
                task['title'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

