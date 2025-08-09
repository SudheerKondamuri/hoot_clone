import 'package:flutter/material.dart';
import 'package:hoot_clone/colors.dart';
//import 'package:hootclone/navigation_bar.dart' as custom_nav;
import 'package:lottie/lottie.dart';

class HootMenu extends StatelessWidget {
  const HootMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false, // hides the default back arrow
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        toolbarHeight: 75,
        title: Center(
          child: Container(
            color: const Color.fromRGBO(
              255,
              255,
              255,
              1,
            ), // White bg to cover grey
            child: Image.asset(
              'assets/images/hootname.png',
              height: 50,
              width: 150,
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                childAspectRatio:
                    1.25, // width is 3 cm and height is 2.4 cm, so childAspectRatio = 3/2.4 = 1.25
                children: const [
                  SkillCard(
                    title: 'Listening',
                    animation: 'assets/animatedicons/volume.gif',
                  ),
                  SkillCard(
                    title: 'Speaking',
                    animation: 'assets/animatedicons/microphone.gif',
                  ),
                  SkillCard(
                    title: 'Reading',
                    animation: 'assets/animatedicons/reading.gif',
                  ),
                  SkillCard(
                    title: 'Writing',
                    animation: 'assets/animatedicons/typewriter.gif',
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                "Leader Board",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black38,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 12),
              // Add your leaderboard widget here
              ClipRRect(
                clipBehavior: Clip.hardEdge,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                    borderRadius: BorderRadius.circular(
                      12,
                    ), // Ensure table has rounded border
                  ),
                  child: Table(
                    border: TableBorder(
                      horizontalInside: BorderSide(
                        color: Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    columnWidths: const {
                      0: FlexColumnWidth(2.5),
                      1: FlexColumnWidth(1.5),
                      2: FlexColumnWidth(1.5),
                    },
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(
                          color: Color(0xFF008738),
                        ),
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              'Name',
                              style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              'Accuracy',
                              style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              'Attempts',
                              style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      _buildRow('OBILINENI SANTOSH', '83%', '650'),
                      _buildRow('KARRI DEEPIKA', '84%', '300'),
                      _buildRow('ANIMIREDDY SAI', '77%', '236'),
                      _buildRow('PAPPU SAI', '61%', '211'),
                      _buildRow('KONDA MANOJ', '67%', '154'),
                    ],
                  ),
                ),
              ),
              WRSLpage(),
            ],
          ),
        ),
      ),

      // bottomNavigationBar: custom_nav.NavigationBar(),
    );
  }
}

class SkillCard extends StatelessWidget {
  final String title;
  final String animation;

  const SkillCard({super.key, required this.title, required this.animation});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE0E0E0), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Stack(
        children: [
          // Wave background image
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: Image.asset(
                'assets/images/boxbacground.jpg',
                fit: BoxFit.cover,
                height: 120, // Adjust height as needed
              ),
            ),
          ),

          // Your existing Row layout
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16.0, left: 16.0),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Color(0xFF008738),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4.0, right: 8.0),
                child: Align(
                  alignment: Alignment.topRight,
                  child: SizedBox(
                    height: 50,
                    width: 50,
                    child: Image.asset(animation, fit: BoxFit.contain),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

TableRow _buildRow(String name, String accuracy, String attempts) {
  const textStyle = TextStyle(
    color: Color(0xFF1D1B20), // Dark text
    fontWeight: FontWeight.w500,
  );

  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.all(12),
        child: Text(name, style: textStyle),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: Text(accuracy, style: textStyle),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: Text(attempts, style: textStyle),
      ),
    ],
  );
}

Container WRSLpage() {
  return Container(
    decoration: BoxDecoration(
      color: secondgreen,
      borderRadius: BorderRadius.circular(15),
    ),
    width: double.infinity,
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: myGreen,
          ),
          child: Text(
            'Listening',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Column(
          children: [
            Text('• Listen actively and focous'),
            SizedBox(height: 10),
            Text('• Listen actively and focous'),
          ],
        )
      ],
    ),
  );
}
