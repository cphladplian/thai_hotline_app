import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubA {
  final String image;
  final String name;
  final String phone;

  SubA({
    required this.image,
    required this.name,
    required this.phone,
  });
}

class SubAHomeUi extends StatefulWidget {
  const SubAHomeUi({super.key});

  @override
  State<SubAHomeUi> createState() => _SubAHomeUiState();
}

class _SubAHomeUiState extends State<SubAHomeUi> {

  Future<void> callNumber(String phoneNumber) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  List<SubA> subAData = [

    SubA(
      image: "assets/images/1146.png",
      name: "กรมทางหลวงชนบท",
      phone: "1146",
    ),

    SubA(
      image: "assets/images/1155.png",
      name: "ตำรวจท่องเที่ยว",
      phone: "1155",
    ),

    SubA(
      image: "assets/images/1193.png",
      name: "ตำรวจทางหลวง",
      phone: "1193",
    ),

    SubA(
      image: "assets/images/1197.png",
      name: "ข้อมูลจราจร",
      phone: "1197",
    ),

    SubA(
      image: "assets/images/1348.png",
      name: "ขสมก.",
      phone: "1348",
    ),

    SubA(
      image: "assets/images/1490.png",
      name: "บขส.",
      phone: "1490",
    ),

    SubA(
      image: "assets/images/1543.png",
      name: "เส้นทางบนทางด่วน",
      phone: "1543",
    ),

    SubA(
      image: "assets/images/1586.png",
      name: "กรมทางหลวง",
      phone: "1586",
    ),

    SubA(
      image: "assets/images/1690.png",
      name: "การรถไฟแห่งประเทศไทย",
      phone: "1690",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: subAData.length + 1,
        itemBuilder: (context, index) {

          if (index == 0) {
            return Column(
              children: [

                const SizedBox(height: 15),

                Text(
                  "สายด่วน",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "การเดินทาง",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Image.asset(
                  "assets/images/hotlinecar.png",
                  width: 270,
                ),

                const SizedBox(height: 20),
              ],
            );
          }

          final item = subAData[index - 1];
          return buildMenuCard(item);
        },
      ),
    );
  }

  Widget buildMenuCard(SubA item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey),
      ),

      child: Row(
        children: [

          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black),
            ),
            child: Image.asset(
              item.image,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  item.name,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  item.phone,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            icon: const Icon(Icons.phone),
            onPressed: () {
              callNumber(item.phone);
            },
          ),
        ],
      ),
    );
  }
}