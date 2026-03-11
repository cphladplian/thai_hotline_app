import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubB {
  final String image;
  final String name;
  final String phone;

  SubB({
    required this.image,
    required this.name,
    required this.phone,
  });
}

class SubBHomeUi extends StatefulWidget {
  const SubBHomeUi({super.key});

  @override
  State<SubBHomeUi> createState() => _SubBHomeUiState();
}

class _SubBHomeUiState extends State<SubBHomeUi> {

  Future<void> callNumber(String phoneNumber) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  List<SubB> subBData = [

    SubB(
      image: "assets/images/191.png",
      name: "เหตุด่วน-เหตุร้าย",
      phone: "191",
    ),

    SubB(
      image: "assets/images/199.png",
      name: "แจ้งไฟไหม้-สัตว์เข้าบ้าน",
      phone: "199",
    ),

    SubB(
      image: "assets/images/191.png",
      name: "สายด่วนรถหาย",
      phone: "1192",
    ),

    SubB(
      image: "assets/images/1196.png",
      name: "อุบัติเหตุทางน้ำ",
      phone: "1196",
    ),

    SubB(
      image: "assets/images/1300.png",
      name: "แจ้งคนหาย",
      phone: "1300",
    ),

    SubB(
      image: "assets/images/1356.png",
      name: "ศูนย์ปลอดภัยคมนาคม",
      phone: "1356",
    ),

    SubB(
      image: "assets/images/1554.png",
      name: "หน่วยแพทย์กู้ชีพ",
      phone: "1554",
    ),

    SubB(
      image: "assets/images/1646.png",
      name: "ศูนย์เอราวัณ",
      phone: "1646",
    ),

    SubB(
      image: "assets/images/1669.png",
      name: "เจ็บป่วยฉุกเฉิน",
      phone: "1669",
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: subBData.length + 1,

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
                  "อุบัติเหตุ",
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

          final item = subBData[index - 1];

          return menuCard(item);
        },
      ),
    );
  }

  Widget menuCard(SubB item) {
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