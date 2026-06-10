import 'package:flutter/material.dart';

class PlaylistVotingScreen extends StatefulWidget {
  const PlaylistVotingScreen({super.key});

  @override
  State<PlaylistVotingScreen> createState() =>
      _PlaylistVotingScreenState();
}

class _PlaylistVotingScreenState
    extends State<PlaylistVotingScreen> {
  int voteCount = 0;

  void upVote() {
    setState(() {
      voteCount++;
    });
  }

  void downVote() {
    setState(() {
      voteCount--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Playlist Voting"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            const Text(
              "Perfect - Ed Sheeran",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Votes : $voteCount",
              style: const TextStyle(
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: upVote,
                  child: const Text("Upvote"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: downVote,
                  child: const Text("Downvote"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}