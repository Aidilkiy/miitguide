import 'package:flutter/material.dart';
import 'package:miitguide/los_degree/bachelor_computer_animation_page.dart';
import 'package:miitguide/los_degree/bachelor_computer_entrepreneurial_management_page.dart';
import 'package:miitguide/los_degree/bachelor_computer_system_page.dart';
import 'package:miitguide/los_degree/bachelor_game_development_page.dart';
import 'package:miitguide/los_degree/bachelor_interactive_multimedia_design_page.dart';
import 'package:miitguide/los_degree/bachelor_iot_page.dart';
import 'package:miitguide/los_degree/bachelor_networking_system_page.dart';
import 'package:miitguide/los_degree/bachelor_software_engineer_page.dart';
import 'package:miitguide/los_degree/bachelor_system_security_page.dart';
import 'package:google_fonts/google_fonts.dart';

class DegreePage extends StatelessWidget {
  final List<Map<String, dynamic>> programs = [
    {
      'title': 'Software Engineering',
      'subtitle': 'Bachelor of Information Technology (Hons)',
      'code': 'JPT/BPP (R3/0613/6/0068) 10/26, MQA/FA14995',
      'description': 'Prepare for careers in software engineering with expertise in software processes, requirements engineering, design, testing, and development.',
      'icon': Icons.code_outlined,
      'page': BachelorSoftwareEngineerPage(),
      'gradient': [Colors.purple.shade700, Colors.deepPurple.shade700],
      'features': [
        'Software Development',
        'Requirements Engineering',
        'Software Testing',
        'System Design',
      ],
    },
    {
      'title': 'Game Development Technology',
      'subtitle': 'Bachelor with Honours',
      'code': 'JPT/BPP (N/0211/6/0002) 10/27, MQA/PA15241',
      'description': 'Specialize in game development and fulfill the growing demand for skilled professionals in the gaming industry.',
      'icon': Icons.sports_esports_outlined,
      'page': BachelorGameDevelopmentPage(),
      'gradient': [Colors.blue.shade900, Colors.cyan.shade800],
      'features': [
        'Game Design',
        '3D Modeling',
        'Game Programming',
        'Interactive Media',
      ],
    },
    {
      'title': 'Internet of Things (IoT)',
      'subtitle': 'Bachelor of Information Technology (Hons)',
      'code': 'JPT/BPP(N/0613/6/0059) 7/27, MQA/PSA 13935',
      'description': 'Focus on Industry Revolution 4.0 with expertise in IoT infrastructure, device integration, and data analytics.',
      'icon': Icons.devices_outlined,
      'page': BachelorIotPage(),
      'gradient': [Colors.teal.shade300, Colors.teal.shade500],
      'features': [
        'IoT Infrastructure',
        'Device Integration',
        'Data Analytics',
        'Industry 4.0',
      ],
    },
    {
      'title': 'Computer System Security',
      'subtitle': 'Bachelor of Information Technology (Hons)',
      'code': 'JPT/BPP (R3/481/6/0125) 11/28, MQA/FA14997',
      'description': 'Specialize in network security, information security management, and cyber forensics.',
      'icon': Icons.security_outlined,
      'page': BachelorSystemSecurityPage(),
      'gradient': [Colors.blueGrey.shade700, Colors.indigo.shade700],
      'features': [
        'Network Security',
        'Cyber Forensics',
        'Security Management',
        'Threat Analysis',
      ],
    },
    {
      'title': 'Computer Systems',
      'subtitle': 'Bachelor of Computer Engineering Technology (Hons)',
      'code': 'JPT/BPP (R2/523/6/0281) 11/28, MQA/FA11162',
      'description': 'Combine computer science and electrical engineering fundamentals for comprehensive technical expertise.',
      'icon': Icons.computer_outlined,
      'page': BachelorComputerSystemPage(),
      'gradient': [Colors.indigo.shade700, Colors.teal.shade700],
      'features': [
        'Engineering Design',
        'System Integration',
        'Technical Solutions',
        'Problem Solving',
      ],
    },
    {
      'title': 'Networking Systems',
      'subtitle': 'Bachelor of Computer Engineering Technology (Hons)',
      'code': 'JPT/BPP (R/0713/6/0019) 12/26, MQA/FA11163',
      'description': 'Focus on digital technologies, network communications, and advanced system management.',
      'icon': Icons.router_outlined,
      'page': BachelorNetworkingSystemPage(),
      'gradient': [Colors.blue.shade700, Colors.lightBlue.shade700],
      'features': [
        'Network Design',
        'System Management',
        'Digital Technologies',
        'Communications',
      ],
    },
    {
      'title': 'Interactive Multimedia Design',
      'subtitle': 'Bachelor of Multimedia Technology (Hons)',
      'code': 'JPT/BPP (R3/0211/6/0019) 10/26, MQA/FA14996',
      'description': 'Create visual effects, animations, and interactive media with industry-focused projects.',
      'icon': Icons.brush_outlined,
      'page': BachelorInteractiveMultimediaDesignPage(),
      'gradient': [Colors.purple.shade700, Colors.pink.shade700],
      'features': [
        'Visual Effects',
        '3D Animation',
        'Web Development',
        'Interactive Design',
      ],
    },
    {
      'title': 'Computer Animation',
      'subtitle': 'Bachelor of Multimedia Technology (Hons)',
      'code': 'JPT/BPP (R3/213/6/0049) 11/28, MQA/FA14993',
      'description': 'Develop technical and creative skills in animation with entrepreneurial focus.',
      'icon': Icons.animation_outlined,
      'page': BachelorComputerAnimationPage(),
      'gradient': [Colors.teal.shade400, Colors.cyan.shade400],
      'features': [
        'Animation Design',
        'Creative Development',
        'Technical Skills',
        'Project Management',
      ],
    },
    {
      'title': 'Computer Entrepreneurial Management',
      'subtitle': 'Bachelor of Business Technology (Hons)',
      'code': 'JPT/BPP (R2/482/6/0108) 11/28, MQA/FA14994',
      'description': 'Combine IT expertise with business management for tech entrepreneurship.',
      'icon': Icons.business_outlined,
      'page': BachelorComputerEntrepreneurialPage(),
      'gradient': [Colors.orange.shade700, Colors.deepOrange.shade700],
      'features': [
        'Business Management',
        'IT Leadership',
        'Entrepreneurship',
        'Tech Innovation',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Degree Programs",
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
                  'assets/degree.jpg',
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
                        "Excellence in Education",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Explore our comprehensive degree programs",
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
              padding: const EdgeInsets.all(16),
              itemCount: programs.length,
              itemBuilder: (context, index) {
                final program = programs[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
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
                        offset: const Offset(0, 4),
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
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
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
                                  const SizedBox(width: 16),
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
                                        const SizedBox(height: 4),
                                        Text(
                                          program['subtitle'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.white.withOpacity(0.9),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          program['code'],
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: Colors.white.withOpacity(0.8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                program['description'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.9),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: (program['features'] as List<String>).map((feature) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    feature,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )).toList(),
                              ),
                              const SizedBox(height: 16),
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
                                  const SizedBox(width: 4),
                                  const Icon(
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