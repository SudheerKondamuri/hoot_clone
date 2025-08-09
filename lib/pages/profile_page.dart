import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hoot_clone/pages/chane_password.dart';
import 'package:hoot_clone/pages/help_page.dart';
import 'package:hoot_clone/pages/home_page.dart';
import 'package:hoot_clone/pages/logout_button.dart';
import 'package:hoot_clone/pages/notifications_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hoot_clone/pages/navigationbar.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Profile",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Container(
                  height: 44,
                  width: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.green),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/thublogo.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Text(
                  info.userName,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  info.email,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => NotificationsPage()),
                    );
                  },
                  child: Bar(Icons.notifications_none, 'Notifications'),
                ),
                GestureDetector(
                  onTap: () async {
                    final url = Uri.parse(
                      'https://technicalhub.io/apps/hoot/privacypolicy.html',
                    );
                    await launchUrl(url);
                    // if (await canLaunchUrl(url)) {
                    //   await launchUrl(url);
                    // } else {
                    //   throw 'Could not launch';
                    // }
                  },
                  child: Bar(Icons.lock_outline, 'Privacy Policy'),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HelpPage()),
                    );
                  },
                  child: Bar(Icons.question_mark, 'Help Center'),
                ),

                Bar(Icons.info_outlined, 'About App'),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ChanePasswordPage()),
                    );
                  },
                  child: Bar(Icons.key, 'Change Password'),
                ),

                GestureDetector(
                  onTap: () {
                    showLogoutDialog(context);
                  },
                  child: Bar(Icons.logout, 'Logout'),
                ),
              ],
            ),
          ),
        ),
      ),
      //bottomNavigationBar: ToogleBar(),
    );
  }
}

Widget Bar(IconData icon, String name) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 5),
    height: 55,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Color(0xFFF4FBF9),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Icon(icon),
        ),
        Text(
          name,
          style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400),
        ),
      ],
    ),
  );
}
