import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChanePasswordPage extends StatefulWidget {
  const ChanePasswordPage({super.key});

  @override
  State<ChanePasswordPage> createState() => _ChanePasswordPageState();
}

class _ChanePasswordPageState extends State<ChanePasswordPage> {
  final oldpass = TextEditingController();
  final pass = TextEditingController();
  final confirmpass = TextEditingController();

  @override
  void dispose() {
    oldpass.dispose();
    pass.dispose();
    confirmpass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      // CHANGE 1: Added this to prevent keyboard resize issues
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xFF008738),
      ),
      // CHANGE 2: Removed backgroundColor to prevent green showing behind white container
      // backgroundColor: Color(0xFF008738), // REMOVED THIS LINE
      body: SafeArea(
        child: Container(
          // CHANGE 3: Added Container with green background to wrap everything
          color: Color(0xFF008738), // Moved green background here
          child: Column(
            children: [
              SizedBox(height: 90),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                  ),
                  child: ClipRRect(
                    // CHANGE 4: Added ClipRRect to ensure content doesn't overflow rounded corners
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                    child: SingleChildScrollView(
                      // CHANGE 5: Added BouncingScrollPhysics for smoother scrolling
                      physics: BouncingScrollPhysics(),
                      child: Padding(
                        // CHANGE 6: Added keyboard-aware padding
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).viewInsets.bottom,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 20),
                            Text(
                              'Change Password',
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            SizedBox(height: 40),
                            Image.asset(
                              'assets/images/hootmenu.png',
                              height: 88,
                            ),
                            SizedBox(height: 30),
                            textField('Old Password', oldpass),
                            textField('Password', pass),
                            PasswordField(
                              hint: 'Confirm Password',
                              controller: confirmpass,
                            ),
                            SizedBox(height: 16),
                            confirm(),
                            SizedBox(height: 60),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Powered By ",
                                  style: GoogleFonts.inter(
                                    fontSize: 10,
                                    color: Colors.black38,
                                  ),
                                ),
                                Image.asset(
                                  'assets/images/darklogo.png',
                                  height: 15,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget confirm() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20),
    width: double.infinity,
    height: 50,
    decoration: BoxDecoration(
      color: Color(0xFF008738),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Center(
      child: Text(
        'Confirm',
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

Widget textField(String hint, TextEditingController controller) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    width: double.infinity,
    child: TextField(
      cursorColor: Colors.green,
      obscureText: true,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock_outline_rounded),
        hintText: hint,
        contentPadding: EdgeInsets.symmetric(vertical: 15),
        border: InputBorder.none,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF008738)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}

class PasswordField extends StatefulWidget {
  final String hint;
  final TextEditingController controller;

  const PasswordField({
    required this.hint,
    required this.controller,
    super.key,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  void _toggleVisibility() {
    // CHANGE 7: Added mounted check for better performance and preventing setState after dispose
    if (mounted) {
      setState(() {
        _obscure = !_obscure;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextField(
        controller: widget.controller,
        obscureText: _obscure,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.lock_outline),
          hintText: widget.hint,
          contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 16),
          suffixIcon: IconButton(
            icon: Icon(
              _obscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: _toggleVisibility,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF008738), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
