import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class DiplomaMultimediaPage extends StatelessWidget {
  const DiplomaMultimediaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Diploma in Multimedia",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.grey.shade300,
        elevation: 4,
        centerTitle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey.shade300, Colors.orange.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeaderCard(),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildSection(
                      title: "Programme Overview",
                      icon: Icons.movie_filter_outlined,
                      content: _buildOverviewContent(),
                    ),
                    _buildSection(
                      title: "Career Opportunities",
                      icon: Icons.work_outline,
                      content: _buildCareerPathsContent(),
                    ),
                    _buildSection(
                      title: "Programme Structure",
                      icon: Icons.view_timeline_outlined,
                      content: _buildProgrammeStructureContent(),
                    ),
                    _buildSection(
                      title: "Multimedia Skills",
                      icon: Icons.palette_outlined,
                      content: _buildSkillsContent(),
                    ),
                    _buildSection(
                      title: "Admission Requirements",
                      icon: Icons.verified_outlined,
                      content: _buildAdmissionContent(),
                    ),
                    _buildSection(
                      title: "Quick Details",
                      icon: Icons.info_outline,
                      content: _buildQuickDetailsContent(),
                    ),
                    const SizedBox(height: 24),
                    _buildApplyButtons(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange.shade400, Colors.deepOrange.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.movie_filter,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Diploma in Multimedia",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Art Design & Creative Multimedia",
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
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "JPT/BPP (R3/0611/4/0049) 06/29, MQA/FA14990",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.orange.shade100),
          ),
          child: Text(
            "A comprehensive program designed to equip students with technical knowledge and skills for employment in industries utilizing multimedia applications, from production houses to television stations and advertising companies.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.5,
              color: Colors.orange.shade900,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Programme Objectives",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
        const SizedBox(height: 12),
        _buildObjectiveItem(
          "Industry Excellence",
          "Develop knowledgeable and innovative multimedia professionals",
          Icons.star,
        ),
        _buildObjectiveItem(
          "Leadership Skills",
          "Foster effective leadership and communication abilities",
          Icons.people,
        ),
        _buildObjectiveItem(
          "Continuous Growth",
          "Promote lifelong learning and professional development",
          Icons.trending_up,
        ),
        _buildObjectiveItem(
          "Professional Ethics",
          "Build ethical and socially responsible practitioners",
          Icons.verified_user,
        ),
      ],
    );
  }
  Widget _buildObjectiveItem(String title, String description, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.orange.shade700),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade900,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCareerPathsContent() {
    return Column(
      children: [
        _buildCareerCategory(
          "Design & Creative",
          ["Desktop Publishing Artist", "Digital Imaging Artist", "Multimedia Designer", "Web Designer"],
          Icons.palette,
        ),
        _buildCareerCategory(
          "Development",
          ["Multimedia Programmer", "Web Developer", "Interactive Media Developer", "Mobile App Developer"],
          Icons.code,
        ),
        _buildCareerCategory(
          "Production",
          ["Video Producer", "Digital Content Creator", "Motion Graphics Designer", "Media Specialist"],
          Icons.movie,
        ),
        _buildCareerCategory(
          "Digital Media",
          ["Social Media Manager", "Digital Marketing Specialist", "Content Strategist", "UX Designer"],
          Icons.public,
        ),
      ],
    );
  }

  Widget _buildCareerCategory(String title, List<String> roles, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.orange.shade400),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: roles.map((role) => _buildRoleChip(role)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleChip(String role) {
    return Chip(
      label: Text(
        role,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: Colors.orange.shade700,
        ),
      ),
      backgroundColor: Colors.orange.shade50,
    );
  }

  Widget _buildProgrammeStructureContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSemesterSection(
          "Semester 1",
          [
            "Principles of Information Technology",
            "Introduction to Multimedia",
            "Penghayatan Etika dan Peradaban",
            "Foreign Language 1",
          ],
        ),
        _buildSemesterSection(
          "Semester 2",
          [
            "Competency English",
            "Foreign Language 2",
            "Visual Communication",
            "Computer Related Mathematics & Statistics",
            "Basic Graphic Design",
            "Introduction to Multimedia Development",
            "Storyboard Concepts",
          ],
        ),
        _buildSemesterSection(
          "Semester 3",
          [
            "Communication English 1",
            "Fundamentals of Programming",
            "Digital Audio and Video",
            "Digital Animation",
            "Web Design",
            "Mobile Application Design and Development",
          ],
        ),
        _buildSemesterSection(
          "Semester 4",
          [
            "Interpersonal Skills",
            "Co-Curriculum",
            "Amalan Islam di Malaysia (L-M) or Religious Practices in Malaysia (I & L-NM)",
          ],
        ),
        _buildSemesterSection(
          "Semester 5",
          [
            "Multimedia Project Management",
            "Interactive Multimedia Authoring",
            "Instructional Design",
            "Database Systems",
            "Communication English 2",
          ],
        ),
        _buildSemesterSection(
          "Semester 6",
          [
            "Final Year Project",
            "Introduction to Entrepreneurship",
            "PHP Web Programming",
            "3D Animation",
          ],
        ),
        _buildSemesterSection(
          "Semester 7",
          [
            "Industrial Training",
          ],
        ),
      ],
    );
  }

  Widget _buildSemesterSection(String semester, List<String> subjects) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            semester,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade900,
            ),
          ),
          const SizedBox(height: 8),
          Column(
            children: subjects.map((subject) => _buildSubjectItem(subject)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectItem(String subject) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.circle, size: 8, color: Colors.orange.shade400),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              subject,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsContent() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.deepOrange.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.deepOrange.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Core Multimedia Skills",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.deepOrange.shade900,
                ),
              ),
              const SizedBox(height: 12),
              _buildSkillItem("Digital Design & Graphics"),
              _buildSkillItem("Web & Mobile Development"),
              _buildSkillItem("Audio & Video Production"),
              _buildSkillItem("3D Animation & Modeling"),
              _buildSkillItem("Interactive Media Design"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSkillItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.star, size: 16, color: Colors.deepOrange.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.deepOrange.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdmissionContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRequirementCard(
          "Local Students",
          "• Pass Certificate MQF level 3 with min CGPA 2.00\n• Pass SPM with min 3 credits\n• Pass STPM with min Grade C in any subject\n• Pass STAM (Grade Maqbul)",
          Icons.school,
        ),
        _buildRequirementCard(
          "International Students",
          "• Complete 11 years of schooling with min Grade C in Math, English, one science/technical subject and 2 other subjects\n• IELTS 5.0 or equivalent",
          Icons.public,
        ),
        const SizedBox(height: 20),
        _buildFeesSection(),
      ],
    );
  }

  Widget _buildRequirementCard(String title, String description, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.orange.shade700),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade900,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeesSection() {
    return Row(
      children: [
        Expanded(
          child: _buildFeeCard(
            "Local Students",
            "RM 5,400",
            "per semester",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFeeCard(
            "International",
            "RM 7,020",
            "per semester",
          ),
        ),
      ],
    );
  }

  Widget _buildFeeCard(String type, String amount, String period) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            type,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.orange.shade700,
            ),
          ),
          Text(
            period,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickDetailsContent() {
    return Column(
      children: [
        _buildDetailRow("Campus", "UniKL MIIT", Icons.location_on_outlined),
        _buildDetailRow("Status", "Full Accredited", Icons.verified_outlined),
        _buildDetailRow("Code", "JPT/BPP (R3/0611/4/0049) 06/29", Icons.numbers_outlined),
        _buildDetailRow("Level", "Diploma", Icons.school_outlined),
        _buildDetailRow("Duration", "2.5 Years (Full-time)", Icons.timer_outlined),
        _buildDetailRow("Intake", "July", Icons.calendar_today_outlined),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.grey.shade700),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget content,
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
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.orange.shade700,
              size: 24,
            ),
          ),
          title: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: content,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplyButtons() {
    return Column(
      children: [
        _buildApplyButton(
          "Apply Now (Malaysian)",
          'https://admission.unikl.edu.my/online/frmHome.php',
          Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildApplyButton(
          "Apply Now (International)",
          'https://www.unikl.edu.my/admission/international-students/undergraduate-international-admission/',
          Colors.deepOrange,
        ),
      ],
    );
  }

  Widget _buildApplyButton(String text, String url, MaterialColor color) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.shade400, color.shade600],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: color.shade200.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () => _launchURL(url),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}