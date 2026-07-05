import 'package:flutter/material.dart';
import 'package:miitguide/los_diploma/diploma_animation_page.dart';
import 'package:miitguide/los_diploma/diploma_engineering_technology_page.dart';
import 'package:miitguide/los_diploma/diploma_information_technology_page.dart';
import 'package:miitguide/los_diploma/diploma_multimedia_page.dart';
import 'package:google_fonts/google_fonts.dart';

class DiplomaPage extends StatelessWidget {
  final List<Map<String, dynamic>> programs = [
    {
      'title': 'Diploma in Animation',
      'code': 'JPT/BPP (R3/0211/4/0092) 04/29, MQA/FA 14991',
      'description': 'This programme is designed to equip students with skills in animation. Digital Animation is widely applied in production of films, videos, advertising architectural visualization, and special effects and in the creation of educational material.',
      'icon': Icons.animation_outlined,
      'page': DiplomaAnimationPage(),
      'gradient': [Colors.purple.shade300, Colors.purple.shade500],
      'features': [
        'Film Production',
        'Special Effects',
        'Traditional Animation',
        'Digital Technology',
      ],
    },
    {
      'title': 'Diploma in Multimedia',
      'code': 'JPT/BPP (R3/0211/4/0093) 06/29, MQA/FA 14992',
      'description': 'This programme prepares students with technical knowledge and skills for employment in industries using multimedia applications. Graduates can work in production houses, television stations, advertising companies, and publishing houses.',
      'icon': Icons.movie_creation_outlined,
      'page': DiplomaMultimediaPage(),
      'gradient': [Colors.orange.shade400, Colors.deepOrange.shade400],
      'features': [
        'Media Production',
        'Digital Publishing',
        'Creative Design',
        'Interactive Media',
      ],
    },
    {
      'title': 'Diploma in Engineering Technology\n(Computer & Networking)',
      'code': 'JPT/BPP (R3/0713/4/0004) 06/29, MQA/FA 15196',
      'description': 'The Computer and Networking Technology program focuses on computer systems and network planning, hardware and software management, programming, and network securities with CISCO CCNA preparation.',
      'icon': Icons.router_outlined,
      'page': DiplomaEngineeringTechnologyPage(),
      'gradient': [Colors.blue.shade600, Colors.cyan.shade600],
      'features': [
        'Network Management',
        'CISCO CCNA Prep',
        'System Security',
        'Hardware & Software',
      ],
    },
    {
      'title': 'Diploma in Information Technology',
      'code': 'JPT/BPP (R3/0611/4/0049) 06/29, MQA/FA14990',
      'description': 'This programme provides comprehensive knowledge in engineering and computing, focusing on hardware and software skills in digital electronics, computer architectures, and software engineering.',
      'icon': Icons.computer_outlined,
      'page': DiplomaInformationTechnologyPage(),
      'gradient': [Colors.indigo.shade300, Colors.indigo.shade500],
      'features': [
        'Software Engineering',
        'Digital Electronics',
        'Project Management',
        'Practical Labs',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Diploma Programs",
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
                  'assets/diploma.jpg',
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
                        "Build Your Future",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Discover our diploma programs",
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