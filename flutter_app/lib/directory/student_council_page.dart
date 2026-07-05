import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentCouncilPage extends StatefulWidget {
  StudentCouncilPage({super.key});

  @override
  _StudentCouncilPageState createState() => _StudentCouncilPageState();
}

class _StudentCouncilPageState extends State<StudentCouncilPage> with TickerProviderStateMixin {
  final List<String> imgList = [
    'assets/pres.jpeg',
    'assets/copres.jpeg',
    'assets/secretary.jpeg',
    'assets/cosec.jpeg',
    'assets/inter.jpeg',
    'assets/entre.jpeg',
    'assets/subentre.jpeg',
    'assets/academic.jpeg',
    'assets/subacademic.jpeg',
    'assets/sport.jpeg',
    'assets/subsport.jpeg',
    'assets/welfare.jpeg',
    'assets/subwelfare.jpeg',
  ];

  final List<String> titles = [
    'President',
    'Deputy President',
    'Secretary',
    'Deputy Secretary',
    'International Relations',
    'Entrepreneurship',
    'Deputy Entrepreneurship',
    'Academic Affairs',
    'Deputy Academic Affairs',
    'Sports & Recreation',
    'Deputy Sports & Recreation',
    'Welfare',
    'Deputy Welfare',
  ];

  late AnimationController _slideController;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "Student Representative Council",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.purple.shade400,
        elevation: 0,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.purple.shade400,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    "Student Leaders ${DateTime.now().year}",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  CarouselSlider.builder(
                    itemCount: imgList.length,
                    itemBuilder: (context, index, realIndex) {
                      return GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.asset(
                                  imgList[index],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  imgList[index],
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.7),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 20,
                                  left: 20,
                                  right: 20,
                                  child: Text(
                                    titles[index],
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: 300,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      aspectRatio: 16/9,
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enableInfiniteScroll: true,
                      autoPlayAnimationDuration: const Duration(milliseconds: 800),
                      viewportFraction: 0.8,
                      onPageChanged: (index, reason) {
                        setState(() {
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Our Mission",
                          style: GoogleFonts.poppins(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple.shade400,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildMissionItem(
                          icon: Icons.people_outline,
                          text: "Contribute to student development and welfare quality via strategic cooperation and research",
                        ),
                        _buildMissionItem(
                          icon: Icons.star_outline,
                          text: "Produce high quality student leaders who promote unity",
                        ),
                        _buildMissionItem(
                          icon: Icons.school_outlined,
                          text: "Develop university image through student development transformation",
                        ),
                        _buildMissionItem(
                          icon: Icons.public_outlined,
                          text: "Contribute to society via knowledge and academic sharing",
                        ),
                        _buildMissionItem(
                          icon: Icons.info_outline,
                          text: "Maintain information delivery system for welfare, safety, and student rights",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Portfolios",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple.shade400,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildPortfolioItem("President"),
                        _buildPortfolioItem("Deputy President"),
                        _buildPortfolioItem("Secretary"),
                        _buildPortfolioItem("Sports, Recreation & Cultural Exco"),
                        _buildPortfolioItem("Welfare & Accommodations Exco"),
                        _buildPortfolioItem("Academic & Spiritual Exco"),
                        _buildPortfolioItem("Entrepreneurial & Public Relation Exco"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMissionItem({required IconData icon, required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.purple.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.purple.shade400,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 16,
                height: 1.5,
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildPortfolioItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // Align to top for wrapping text
        children: [
          Icon(
            Icons.arrow_right,
            color: Colors.purple.shade400,
            size: 20, // Reduced icon size
          ),
          const SizedBox(width: 4), // Reduced spacing
          Expanded( // Added Expanded to allow text wrapping
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 14, // Reduced font size
                color: Colors.grey.shade800,
              ),
              softWrap: true, // Ensure text wraps
              overflow: TextOverflow.visible, // Allow text to wrap to next line
            ),
          ),
        ],
      ),
    );
  }
}