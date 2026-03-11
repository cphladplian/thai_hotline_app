import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubD {
  final String image;
  final String name;
  final String phone;

  SubD({
    required this.image,
    required this.name,
    required this.phone,
  });
}

class SubDHomeUi extends StatefulWidget {
  const SubDHomeUi({super.key});

  @override
  State<SubDHomeUi> createState() => _SubDHomeUiState();
}

class _SubDHomeUiState extends State<SubDHomeUi> {

  Future<void> callNumber(String phoneNumber) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  List<SubD> subDData = [

    SubD(
      image: "assets/images/1130.png",
      name: "การไฟฟ้านครหลวง",
      phone: "1130",
    ),

    SubD(
      image: "assets/images/1129.png",
      name: "การไฟฟ้าส่วนภูมิภาค",
      phone: "1129",
    ),

    SubD(
      image: "assets/images/1416.png",
      name: "การไฟฟ้าฝ่ายผลิต",
      phone: "1416",
    ),

    SubD(
      image: "assets/images/1125.png",
      name: "การประปานครหลวง",
      phone: "1125",
    ),

    SubD(
      image: "assets/images/1662.png",
      name: "การประปาส่วนภูมิภาค",
      phone: "1662",
    ),

    SubD(
      image: "assets/images/true.png",
      name: "True",
      phone: "1242",
    ),

    SubD(
      image: "assets/images/dtac.png",
      name: "Dtac",
      phone: "1678",
    ),

    SubD(
      image: "assets/images/ais.png",
      name: "AIS",
      phone: "1175",
    ),

    SubD(
      image: "assets/images/tot.png",
      name: "TOT",
      phone: "1662",
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: subDData.length + 1,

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
                  "สาธารณูปโภค",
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

          final item = subDData[index - 1];

          return menuCard(item);
        },
      ),
    );
  }

  Widget menuCard(SubD item) {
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