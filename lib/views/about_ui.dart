import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.amber,
        title: Text('สายด่วน THAILAND'),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 22,
          color: Colors.black,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50),
            Text(
              'ผู้จัดทำ',
              style: GoogleFonts.inter(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
            Image.asset(
            'assets/images/sau.png',
            width: 200,
          ),
          SizedBox(height: 10),
          Text(
            'มหาวิทยาลัยเอเชียอาคเนย์',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 30),
           Image.asset(
            'assets/images/image.jpg',
            width: 200,
          ),
          SizedBox(height: 10),
          Text(
            '6619410061',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Chatinon Phladplian',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            's6619410061@sau.ac.th',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Computer Engineering',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'Engineering',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          ],
        ),
      ),
    );
  }
}
