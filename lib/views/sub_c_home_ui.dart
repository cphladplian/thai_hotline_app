import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class SubC {
  final String image;
  final String name;
  final String phone;

  SubC({
    required this.image,
    required this.name,
    required this.phone,
  });
}

class SubCHomeUi extends StatefulWidget {
  const SubCHomeUi({super.key});

  @override
  State<SubCHomeUi> createState() => _SubCHomeUiState();
}

class _SubCHomeUiState extends State<SubCHomeUi> {

  Future<void> callNumber(String phoneNumber) async {
    final Uri uri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  List<SubC> subCData = [

    SubC(
      image: "assets/images/1333.png",
      name: "ธนาคารกรุงเทพ",
      phone: "1333",
    ),

    SubC(
      image: "assets/images/1115.png",
      name: "ธนาคารออมสิน",
      phone: "1115",
    ),

    SubC(
      image: "assets/images/กสิกร.png",
      name: "ธนาคารกสิกรไทย",
      phone: "02-888-8888",
    ),

    SubC(
      image: "assets/images/กรุงไทย.png",
      name: "ธนาคารกรุงไทย",
      phone: "02-111-1111",
    ),

    SubC(
      image: "assets/images/กรุงศรี.png",
      name: "ธนาคารกรุงศรีอยุธยา",
      phone: "1572",
    ),

    SubC(
      image: "assets/images/ttb.png",
      name: "ธนาคารทหารไทยธนชาต",
      phone: "1428",
    ),

    SubC(
      image: "assets/images/citibank.png",
      name: "Citibank",
      phone: "1588",
    ),

    SubC(
      image: "assets/images/lhbank.png",
      name: "LH Bank",
      phone: "1327",
    ),

    SubC(
      image: "assets/images/ธอส.png",
      name: "ธนาคารอาคารสงเคราะห์",
      phone: "02-645-9000",
    ),

    SubC(
      image: "assets/images/scb.png",
      name: "ธนาคารไทยพาณิชย์",
      phone: "02-777-7777",
    ),

    SubC(
      image: "assets/images/Kiatnakinphatra.png",
      name: "ธนาคารเกียรตินาคินภัทร",
      phone: "02-165-5555",
    ),

    SubC(
      image: "assets/images/ไทยเดรดิต.png",
      name: "ธนาคารไทยเครดิต",
      phone: "02-697-5454",
    ),

    SubC(
      image: "assets/images/UOB.png",
      name: "UOB",
      phone: "02-285-1555",
    ),

    SubC(
      image: "assets/images/tisco.png",
      name: "TISCO",
      phone: "02-633-6000",
    ),

    SubC(
      image: "assets/images/อิสลาม.png",
      name: "ธนาคารอิสลามแห่งประเทศไทย",
      phone: "02-204-2766",
    ),

    SubC(
      image: "assets/images/cimb.png",
      name: "CIMB THAI",
      phone: "02-626-7777",
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: subCData.length + 1,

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
                  "ธนาคาร",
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

          final item = subCData[index - 1];

          return menuCard(item);
        },
      ),
    );
  }

  Widget menuCard(SubC item) {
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