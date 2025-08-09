import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
        title: Text(
          'Help Center',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(15),
              child: Image.asset('assets/images/logo-white.png', height: 70),
            ),
            SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                final emailUrl = Uri(
                  scheme: 'mailto',
                  path: 'support@aihoot.in',
                );
                await launchUrl(emailUrl);
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 15),
                height: 80,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFF4FBF9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Icon(
                        Icons.mail_outline,
                        size: 35,
                        color: Colors.green.shade800,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //Spacer(),
                        Text(
                          "Email Us",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "support@aihoot.in",
                          style: GoogleFonts.inter(color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
