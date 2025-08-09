import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:hoot_clone/pages/navigationbar.dart';
import 'package:hoot_clone/pages/notifications_page.dart';

class info {
  static String userName = 'KONDAMURI SATYA SUDHEER';
  static String email = '23P31A0577@acet.ac.in';
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final String greeting = getGreeting();
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 255, 255, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        toolbarHeight: 120,
        title: LayoutBuilder(
          builder: (context, constraints) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage('assets/images/thublogo.png'),
                  radius: 25,
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 6,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          greeting,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF222222),
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          info.userName,
                          style: GoogleFonts.inter(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF999999),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 40,
                  child: IconButton(
                    icon: const Icon(FeatherIcons.bell),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => NotificationsPage()),
                      );
                    },
                    tooltip: "Notifications",
                  ),
                ),
              ],
            );
          },
        ),
      ),

      body: Column(
        children: [
          Container(
            height: 190,
            clipBehavior: Clip.antiAlias, // ✅ Added clipping for main container
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.5),
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black26, width: 1),
              color: Colors.white,
            ),
            margin: EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Image.asset(
                      'assets/images/hootname.png',
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Container(
                      height: 50,
                      width: 60,
                      clipBehavior: Clip.antiAlias, // ✅ Added clipping
                      decoration: BoxDecoration(color: Color(0xFFE5F5E9)),
                      child: Center(
                        child: Text(
                          'L',
                          style: TextStyle(
                            fontSize: 24,
                            fontFamily: 'hubot-sans',
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF008738),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 1),

                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Container(
                      height: 50,
                      width: 50,
                      clipBehavior: Clip.antiAlias, // ✅ Added clipping
                      decoration: BoxDecoration(color: Color(0xFFFFF3E0)),
                      child: Center(
                        child: Text(
                          'S',
                          style: TextStyle(
                            fontFamily: 'hubot-sans',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFFFB300),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 1),

                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Container(
                      height: 50,
                      width: 50,
                      clipBehavior: Clip.antiAlias, // ✅ Added clipping
                      decoration: BoxDecoration(color: Color(0xFFF1F8E9)),
                      child: Center(
                        child: Text(
                          'R',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF64DD17),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 1),

                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Container(
                      height: 50,
                      width: 50,
                      clipBehavior: Clip.hardEdge, // ✅ Added clipping
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(15),
                        ),
                        color: Color(0xFFE3F2FD),
                      ),
                      child: Center(
                        child: Text(
                          'W',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF40C4FF),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 0),
              ],
            ),
          ),
        ],
      ),

      //bottomNavigationBar: ToogleBar(),
    );
  }

  String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning!';
    } else if (hour < 17) {
      return 'Good Afternoon!';
    } else {
      return 'Good Evening!';
    }
  }
}
