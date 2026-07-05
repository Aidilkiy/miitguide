import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class DiplomaEngineeringTechnologyPage extends StatelessWidget {
  const DiplomaEngineeringTechnologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Diploma in Networking Technology",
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
            colors: [Colors.grey.shade300, Colors.blue.shade50],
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
                      icon: Icons.router_outlined,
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
                      title: "Technical Skills",
                      icon: Icons.settings_ethernet,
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
          colors: [Colors.blue.shade600, Colors.cyan.shade600],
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
                  Icons.devices_other,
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
                      "Diploma in Networking Technology",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Information & Computing Technology",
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
              "JPT : R3/0713/4/0004 MQA : MQA/FA15196",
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
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade100),
          ),
          child: Text(
            "A comprehensive program focused on computer networking and IT, featuring Cisco Academy Certification and professional recognition to prepare graduates for the digital technology industry.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.5,
              color: Colors.blue.shade900,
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
          "Technical Excellence",
          "Develop competent professionals for IT and networking industries",
          Icons.router,
        ),
        _buildObjectiveItem(
          "Leadership Skills",
          "Foster effective communication and teamwork abilities",
          Icons.groups,
        ),
        _buildObjectiveItem(
          "Professional Growth",
          "Promote lifelong learning and continuous improvement",
          Icons.trending_up,
        ),
        _buildObjectiveItem(
          "Industry Ready",
          "Prepare for business and entrepreneurial opportunities",
          Icons.business,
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
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue.shade700),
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
          "Network Engineering",
          ["Assistant Network Engineer", "Network Administrator", "Systems Engineer", "Network Support Specialist"],
          Icons.router,
        ),
        _buildCareerCategory(
          "System Administration",
          ["System Administrator", "IT Support Engineer", "Infrastructure Specialist", "Server Administrator"],
          Icons.computer,
        ),
        _buildCareerCategory(
          "Security & Compliance",
          ["Network Security Specialist", "Security Administrator", "Compliance Analyst", "Security Operations"],
          Icons.security,
        ),
        _buildCareerCategory(
          "Technical Support",
          ["Technical Support Engineer", "Help Desk Specialist", "IT Support Technician", "Field Service Engineer"],
          Icons.build,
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
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.blue.shade400),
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
          color: Colors.blue.shade700,
        ),
      ),
      backgroundColor: Colors.blue.shade50,
    );
  }

  Widget _buildProgrammeStructureContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSemesterSection(
          "Semester 1",
          [
            "IT Essentials",
            "Co-Curriculum",
            "Penghayatan Etika dan Peradaban",
          ],
        ),
        _buildSemesterSection(
          "Semester 2",
          [
            "Competency English",
            "Foreign Language 1",
            "Fundamentals of Programming",
            "Introduction to Networks",
            "Electrical Circuit Analysis",
            "Technical Mathematics I",
          ],
        ),
        _buildSemesterSection(
          "Semester 3",
          [
            "Digital Principles",
            "Routing and Switching Essentials",
            "Communication English 1",
            "Network Programming",
            "Engineering Mathematics",
            "Foreign Language 2",
          ],
        ),
        _buildSemesterSection(
          "Semester 4",
          [
            "Interpersonal Skills",
            "Server System Administration",
            "Amalan Islam di Malaysia (L-M) or Religious Practices in Malaysia(I & L-NM)",
          ],
        ),
        _buildSemesterSection(
          "Semester 5",
          [
            "Communication English 2",
            "Scaling Networks",
            "Network Security",
            "Project Design",
            "Wireless Networking",
            "Industrial Revolution and Technology",
          ],
        ),
        _buildSemesterSection(
          "Semester 6",
          [
            "Final Year Project",
            "Connecting Networks",
            "Introduction to Entrepreneurship",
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
          Icon(Icons.circle, size: 8, color: Colors.blue.shade400),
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
            color: Colors.cyan.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.cyan.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Technical Certifications",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.cyan.shade900,
                ),
              ),
              const SizedBox(height: 12),
              _buildSkillItem("Cisco Certified Network Associate (CCNA)"),
              _buildSkillItem("Network Security Fundamentals"),
              _buildSkillItem("System Administration"),
              _buildSkillItem("Network Programming"),
              _buildSkillItem("Infrastructure Management"),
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
          Icon(Icons.check_circle, size: 16, color: Colors.cyan.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.cyan.shade900,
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
      children: [_buildRequirementCard(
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
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue.shade700),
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
            "RM 6,480",
            "per semester",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFeeCard(
            "International",
            "RM 8,460",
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
              color: Colors.blue.shade700,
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
        _buildDetailRow("Code", "R3/0713/4/0004", Icons.numbers_outlined),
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
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.blue.shade700,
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
          Colors.blue,
        ),
        const SizedBox(height: 12),
        _buildApplyButton(
          "Apply Now (International)",
          'https://www.unikl.edu.my/admission/international-students/undergraduate-international-admission/',
          Colors.cyan,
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