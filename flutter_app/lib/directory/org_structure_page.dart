import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class OrgStructurePage extends StatelessWidget {
  const OrgStructurePage({super.key});

  Future<void> _launchEmail(String email, BuildContext context) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    try {
      await launchUrl(emailUri);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Cannot open email client",
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.red.shade400,
        ),
      );
    }
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.purple.shade400,
            Colors.purple.shade600,
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildStaffCard({
    required String title,
    required String subtitle,
    required String imagePath,
    String? email,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          showDialog(
          context: context,
          barrierDismissible: true, // Allow clicking outside to dismiss
          builder: (context) => GestureDetector(
            onTap: () => Navigator.pop(context), // Tap anywhere to close
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Removed Hero widget for better performance
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  if (email != null) ...[
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _launchEmail(email, context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.email_outlined,
                              size: 16,
                              color: Colors.purple.shade400,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Email',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.purple.shade400,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "Organization Structure",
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
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 40),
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
                    "Leadership Team",
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Meet our dedicated management team",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildStaffCard(
                    context: context,
                    title: "Dean / Head of Campus",
                    subtitle: "Associate Professor. Ts. Dr. Mohd Nizam Husen",
                    email: "mnizam@unikl.edu.my",
                    imagePath: 'assets/NizamHusen.jpg',
                  ),
                  _buildSectionTitle('Academic & Technology'),
                  _buildStaffCard(
                    context: context,
                    title: "Deputy Dean",
                    subtitle: "Dr. Shafiza Mohd Shariff",
                    email: "shafiza@unikl.edu.my",
                    imagePath: 'assets/Shafiza.jpg',
                  ),
                 _buildStaffCard(
                    context: context,
                    title: "Visual Arts and Entertainment Section",
                    subtitle: "Head of Section: Dr. Mohd Rosli bin Arshad",
                    email: "mrosli@unikl.edu.my",
                    imagePath: 'assets/rosli.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Informatics & Analytics",
                    subtitle: "Head of Section: Ts. Yuhanis Omar",
                    email: "yuhanis@unikl.edu.my",
                    imagePath: 'assets/yuhanis.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Software Engineering Section",
                    subtitle: "Head of Section: Noor Widasuria Abu Bakar",
                    email: "widasuria@unikl.edu.my",
                    imagePath: 'assets/widasuria.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Cybersecurity & Technological Convergence",
                    subtitle: "Head of Section: Ts. Herny Ramadhani Mohd Husny Hamid",
                    imagePath: 'assets/ramadhani.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Computer Engineering Technology Section",
                    subtitle: "Head of Section: Sayed Aziz Sayed Hussin",
                    email: "sayedaziz@unikl.edu.my",
                    imagePath: 'assets/aziz.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Korean Education Center Section",
                    subtitle: "Head of Section: Grad. Eng. Mohd Hafizul Ismail",
                    email: "mhafizul@unikl.edu.my",
                    imagePath: 'assets/hafizul.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Foundation Center Section",
                    subtitle: "Head of Section: Ts. Tiliza Awang Mat",
                    email: "tiliza@unikl.edu.my",
                    imagePath: 'assets/tiliza.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Postgraduate Section",
                    subtitle: "Head of Section: Ts. Dr. Irma Syarlina Che Ilias",
                    email: "irmasyarlina@unikl.edu.my",
                    imagePath: 'assets/irma.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Quality Assurance Section",
                    subtitle: "Head of Section: Zailatul Syeema Mahadi",
                    email: "syeema@unikl.edu.my",
                    imagePath: 'assets/zailatul.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Research & Innovation Section",
                    subtitle: "Head of Section: Dr. Juliana Jaafar",
                    email: "jjuliana@unikl.edu.my",
                    imagePath: 'assets/juliana.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Academic Services Section",
                    subtitle: "Head of Section: Nor Zaini Zakaria",
                    imagePath: 'assets/zaini.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Creative Multimedia Technology",
                    subtitle: "Head of Section: Mastika Mustafa",
                    email: "mastika@unikl.edu.my",
                    imagePath: 'assets/mastika.jpg',
                  ),

                  // International Partnership Section
                  _buildSectionTitle('International, Industrial & Institutional Partnership'),
                  _buildStaffCard(
                    context: context,
                    title: "Deputy Dean",
                    subtitle: "Associate Professor. Ts. Dr. Bazilah Hj A Talip",
                    email: "bazilah@unikl.edu.my",
                    imagePath: 'assets/bazilah.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Teknoputra Unit",
                    subtitle: "Head of Section: Dr. Mohd Hafiz Faizal Mohamad Kamil",
                    imagePath: 'assets/hafiz.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Industrial Linkages Section",
                    subtitle: "Head of Section: Ts. Dr. Farahwahida Mohd Abu Bakar",
                    imagePath: 'assets/farahwahida.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "International Partnership Unit",
                    subtitle: "Head of Section: Ms. Aruna Azariah Rajendram",
                    email: "arunarajendram@unikl.edu.my",
                    imagePath: 'assets/aruna.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Advancement & Continuing Education Unit (ACE)",
                    subtitle: "Head of Section: Mr. Norhisham Supardi",
                    imagePath: 'assets/norhisham.jpg',
                  ),

                  // Student Development Section
                  _buildSectionTitle('Student Development & Campus Lifestyle'),
                  _buildStaffCard(
                    context: context,
                    title: "Deputy Dean",
                    subtitle: "Wan Suriyani Che Wan Ahmad",
                    email: "wansuriani@unikl.edu.my",
                    imagePath: 'assets/suriyani.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "MeSRA Section",
                    subtitle: "Head of Section: Ms Radziana Abdul Rahman",
                    imagePath: 'assets/radziana.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Campus Lifestyle Section",
                    subtitle: "Head of Section: Mohd Zaharudin Bin Mohd Hanafiah",
                    imagePath: 'assets/zaharudin.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Student Development Section",
                    subtitle: "Head of Section: Associate Professor. Dr Wardatul Aishah Musa",
                    email: "wardatulaishah@unikl.edu.my",
                    imagePath: 'assets/wardatul.jpg',
                  ),

                  // Management & Finance Section
                  _buildSectionTitle('Management & Finance'),
                  _buildStaffCard(
                    context: context,
                    title: "Head of Management and Finance",
                    subtitle: "Head of Unit: Mohd Adzrin Mukhtar",
                    imagePath: 'assets/adzrin.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Finance Unit",
                    subtitle: "Vacant",
                    imagePath: 'assets/vacant.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "HCU Unit",
                    subtitle: "Head of Unit: Herdawati Azlin Hussin",
                    imagePath: 'assets/herdawati.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Admin & Asset Management Unit",
                    subtitle: "Head of Unit: Mohd Adzrin Mukhtar",
                    imagePath: 'assets/adzrin.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Administration Facilities & Management Unit",
                    subtitle: "Head of Unit: Ts. Mohd Saifulnizam Said",
                    imagePath: 'assets/saifulnizam.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Procurement Unit",
                    subtitle: "Head of Unit: Mohammad Noor Akmal Md Shukri",
                    imagePath: 'assets/akmal.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Information Technology Unit",
                    subtitle: "Vacant",
                    imagePath: 'assets/vacant.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Corporate Communication Unit",
                    subtitle: "Vacant",
                    imagePath: 'assets/vacant.jpg',
                  ),
                  _buildStaffCard(
                    context: context,
                    title: "Digital Media Unit",
                    subtitle: "Head of Unit: Kamarulzaman Ithnain",
                    imagePath: 'assets/kamarulzaman.jpg',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}