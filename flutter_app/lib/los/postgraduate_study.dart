import 'package:flutter/material.dart';
import 'package:miitguide/los_master/doctor_of_philosophy_page.dart';
import 'package:miitguide/los_master/master_computer_science_page.dart';
import 'package:miitguide/los_master/master_creative_digital_media.page.dart';
import 'package:miitguide/los_master/master_information_technology_page.dart';
import 'package:google_fonts/google_fonts.dart';

class PostgraduateStudyPage extends StatelessWidget {
  final List<Map<String, dynamic>> programs = [
    {
      'title': 'Master in Creative Digital Media',
      'code': 'JPT/BPP (N/213/7/0324) 11/24, MQA/SWA16755',
      'description': 'This Master program is designed to meet the growing demand for emerging professionals with expertise in a strongly integrated manner, of Multimedia with specialization in visual communication, digital media production, web technologies, computer animation and human-computer interaction. This expertise is needed for the fast-growing field of digital media and also due to demands for creative contents.',
      'icon': Icons.palette_outlined,
      'page': MasterCreativeDigitalMediaPage(),
      'gradient': [Colors.purple.shade200, Colors.purple.shade400],
    },
    {
      'title': 'Master in Computer Science',
      'code': 'JPT/BPP (R/481/7/0753) 04/26, MQA/SWA7972',
      'description': 'This is a unique master programme that helps working adult continues their education to advance their career. It is focuses on system and networking and also software engineering which is highly demanded in today technology.',
      'icon': Icons.computer_outlined,
      'page': MasterComputerSciencePage(),
      'gradient': [Colors.blue.shade200, Colors.blue.shade400],
    },
    {
      'title': 'Master of Information Technology',
      'code': 'JPT/BPP (R3/481/7/0542) 10/27, MQA A8064',
      'description': 'Career Path:\n• Research and Development Engineer\n• Academician\n• Researcher\n• Consultant',
      'icon': Icons.devices_outlined,
      'page': MasterInformationTechnologyPage(),
      'gradient': [Colors.teal.shade200, Colors.teal.shade400],
    },
    {
      'title': 'Doctor of Philosophy (Information Technology)',
      'code': 'JPT/BPP (R3/481/8/0591) 01/30, MQA A8279',
      'description': 'Career Path:\n• Research and Development Engineer\n• Academician\n• Researcher\n• Consultant',
      'icon': Icons.school_outlined,
      'page': DoctorOfPhilosophyPage(),
      'gradient': [Colors.indigo.shade200, Colors.indigo.shade400],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Postgraduate Programs",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.grey.shade300,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset(
                  'assets/postgraduate.jpg',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Shape Your Future",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Explore our postgraduate programs",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: programs.length,
              itemBuilder: (context, index) {
                final program = programs[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: program['gradient'],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: program['gradient'][0].withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => program['page'],
                            ),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      program['icon'],
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          program['title'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          program['code'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.white.withOpacity(0.9),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Text(
                                program['description'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.9),
                                  height: 1.5,
                                ),
                              ),
                              SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    'Learn More',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}