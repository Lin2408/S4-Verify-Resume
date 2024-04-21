import 'package:flutter/material.dart';
import 'package:verified_resume_2/models/user.dart';
import 'package:verified_resume_2/models/reseme.dart';
import 'package:verified_resume_2/business/user_service.dart';
import 'package:swipe_cards/draggable_card.dart';
import 'package:swipe_cards/swipe_cards.dart';
import 'package:provider/provider.dart';

class UserCard extends StatelessWidget {
  const UserCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<UserService>(
      builder: (context, userService, _) {
        final resumes = userService.getAllResumes();

        return SwipeCards(
          matchEngine: MatchEngine(
            swipeItems: resumes.map((resume) {
              return SwipeItem(
                content: resume,
                likeAction: () {
                  userService.addToFavorites(resume);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Liked "),
                      duration: Duration(milliseconds: 500),
                    ),
                  );
                },
                nopeAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Nope "),
                      duration: Duration(milliseconds: 500),
                    ),
                  );
                },
                superlikeAction: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Superliked "),
                      duration: Duration(milliseconds: 500),
                    ),
                  );
                },
                onSlideUpdate: (SlideRegion? region) async {
                  print("Region $region");
                },
              );
            }).toList(),
          ),
          itemBuilder: (BuildContext context, int index) {
            UserResume resume = resumes[index];
            return Stack(
              children: [
                // Card with resume information
                Positioned.fill(
                  child: Card(
                    elevation: 4,
                    shadowColor: Colors.grey.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 160), // Adjust the height to make space for the avatar
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                _buildInfoBox('Skills', resume.skills),
                                _buildInfoBox('Education', resume.education),
                                _buildInfoBox('Goal', resume.goal),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // UserGoalWidget
                Positioned(
                  top: 300, // Adjust top position as necessary
                  left: 0,
                  right: 0,
                  child: _UserGoalWidget(goal: resume.goal),
                ),
              ],
            );
          },
          onStackFinished: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Stack Finished"),
                duration: Duration(milliseconds: 500),
              ),
            );
          },
          itemChanged: (SwipeItem item, int index) {
            print("item: ${item.content.name}, index: $index");
          },
          leftSwipeAllowed: true,
          rightSwipeAllowed: true,
          upSwipeAllowed: true,
          fillSpace: true,
          likeTag: Container(
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(border: Border.all(color: Colors.green)),
            child: Text('Like'),
          ),
          nopeTag: Container(
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(border: Border.all(color: Colors.red)),
            child: Text('Pass'),
          ),
          superLikeTag: Container(
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(border: Border.all(color: Colors.orange)),
            child: Text('Super Like'),
          ),
        );
      },
    );
  }

  Widget _buildInfoBox(String title, String content) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.0),
      width: double.infinity,
      child: Center(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10.0),
          ),
          padding: EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text(
                content,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _UserGoalWidget({required String goal}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        goal,
        textAlign: TextAlign.center,
        style: TextStyle(fontStyle: FontStyle.italic),
      ),
    );
  }

  
}