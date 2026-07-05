import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class BachelorComputerSystemPage extends StatelessWidget {
  const BachelorComputerSystemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bachelor of Computer Engineering Technology",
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
            colors: [Colors.grey.shade300, Colors.indigo.shade50],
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
                      icon: Icons.computer,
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
                      title: "Engineering Skills",
                      icon: Icons.precision_manufacturing,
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
          colors: [Colors.indigo.shade700, Colors.teal.shade700],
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
                  Icons.memory,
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
                      "Bachelor of Computer Engineering Technology",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Computer Systems",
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
              "JPT/BPP (R2/0713/6/0023) 11/28, MQA/FA11162",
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
            color: Colors.indigo.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.indigo.shade100),
          ),
          child: Text(
            "This programme equips students with essential knowledge and skills in integrated hardware and software systems, enabling them to design, implement, and test creative solutions to engineering problems. With expertise in both hardware and software aspects, graduates are prepared for high-demand positions in computer engineering.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.5,
              color: Colors.indigo.shade900,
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
          "Develop competent computer systems engineers",
          Icons.memory,
        ),
        _buildObjectiveItem(
          "System Integration",
          "Master hardware and software integration skills",
          Icons.integration_instructions,
        ),
        _buildObjectiveItem(
          "Innovation Focus",
          "Foster creative problem-solving in engineering",
          Icons.lightbulb_outline,
        ),
        _buildObjectiveItem(
          "Professional Practice",
          "Build ethical and responsible engineers",
          Icons.verified_user,
        ),
        _buildObjectiveItem(
          "Industry Impact",
          "Enable technological entrepreneurship and leadership",
          Icons.trending_up,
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
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.teal.shade700),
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
          "Computer Systems",
          ["Computer Systems Engineer", "Hardware Engineer", "Systems Architect", "Technical Lead"],
          Icons.computer,
        ),
        _buildCareerCategory(
          "Embedded Systems",
          ["Embedded Systems Engineer", "IoT Developer", "Firmware Engineer", "Systems Programmer"],
          Icons.developer_board,
        ),
        _buildCareerCategory(
          "Network Engineering",
          ["Network Systems Engineer", "Infrastructure Engineer", "Network Architect", "Cloud Engineer"],
          Icons.router,
        ),
        _buildCareerCategory(
          "Research & Development",
          ["R&D Engineer", "Research Scientist", "Technology Consultant", "Systems Analyst"],
          Icons.science,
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
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.indigo.shade400),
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
          color: Colors.indigo.shade700,
        ),
      ),
      backgroundColor: Colors.indigo.shade50,
    );
  }
  Widget _buildProgrammeStructureContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSemesterSection(
          "Semester 1",
          [
            "Engineering Mathematics 1",
            "Digital Principles",
            "C Programming",
            "Engineering Physics",
            "Fundamental English",
            "Professional English 1",
            "Falsafah dan Isu Semasa / Philosophy and Current Issues (L)",
            "Bahasa Melayu Komunikasi 2 (I)",
          ],
        ),
        _buildSemesterSection(
          "Semester 2",
          [
            "Engineering Mathematics 2",
            "Network Fundamentals",
            "Electrical Circuit Analysis",
            "Object – Oriented Programming",
            "Electromagnetics for Engineers",
            "Co-Curriculum",
          ],
        ),
        _buildSemesterSection(
          "Semester 3",
          [
            "Discrete Mathematics for IT",
            "Operating System Administration",
            "Microprocessor and Microcontroller Systems",
            "Electronics",
            "Network Routing and Switching",
            "Foreign Language 1",
            "Innovation Management",
          ],
        ),
        _buildSemesterSection(
          "Semester 4",
          [
            "Probability and Statistic for IT",
            "IoT Network",
            "Embedded System",
            "Network Operating System",
            "Sensor Technology for IoT",
            "Foreign Language 2",
            "Penghayatan Etika dan Peradaban (L)",
            "Falsafah dan Isu Semasa / Philosophy and Current Issues (I)",
          ],
        ),
        _buildSemesterSection(
          "Semester 5",
          [
            "Technopreneurship",
            "Artificial Intelligence",
            "Data Structures and Algorithms",
            "DevOps Essential",
            "Database Management Systems",
            "Engineering Ethics & Society",
            "Isu-isu Kontemporari Muslim di Malaysia (L-M)",
            "Culture and Lifestyle in Malaysia 2 (L-NM & I)",
          ],
        ),
        _buildSemesterSection(
          "Semester 6",
          [
            "Data Science Essentials",
            "Design Project",
            "Computer System Security",
            "Final Year Project 1",
            "Professional English 2",
            "Elective 1",
          ],
        ),
        _buildSemesterSection(
          "Semester 7",
          [
            "Elective BCE 2",
            "Elective BCE 3",
            "Elective BCE 4",
            "Final Year Project 2",
          ],
        ),
        _buildSemesterSection(
          "Semester 8",
          [
            "Industrial Training",
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.teal.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Elective Courses",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal.shade900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "• System Performance and Modeling\n• Pattern Recognition\n• Computer Vision\n• Mobile And Ubiquitous Computing\n• Internet Programming\n• Network Services Administration\n• Cloud Computing\n• Selected Topics in Communication Systems",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.teal.shade800,
                ),
              ),
            ],
          ),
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
          Icon(Icons.circle, size: 8, color: Colors.indigo.shade400),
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
            color: Colors.indigo.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.indigo.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Core Engineering Skills",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.indigo.shade900,
                ),
              ),
              const SizedBox(height: 12),
              _buildSkillItem("Computer Hardware & Architecture"),
              _buildSkillItem("Embedded Systems Design"),
              _buildSkillItem("Electronics & Circuit Design"),
              _buildSkillItem("System Integration & Testing"),
              _buildSkillItem("Network Infrastructure"),
              _buildSkillItem("IoT & Sensor Technologies"),
              _buildSkillItem("Software Development"),
              _buildSkillItem("Cloud Computing & Virtualization"),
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
          Icon(Icons.check_circle, size: 16, color: Colors.indigo.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.indigo.shade900,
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
          "• Minimum MUET Band 2\n• Pass STPM with min Grade C (CGPA 2.0) in Mathematics and one relevant science subject\n• Diploma in Engineering/Technology with min CGPA 2.0\n• Technical/Vocational/Skills Diploma with min CGPA 2.0",
          Icons.school,
        ),
        _buildRequirementCard(
          "International Students",
          "• Complete 12 years of schooling\n• Pass High School Certificate/A-levels with min Grade C (60%) in any 2 subjects\n• Min Grade C (60%) in Mathematics at Secondary School/O-level",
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
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.indigo.shade700),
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
            "RM 6,750",
            "per semester",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFeeCard(
            "International",
            "RM 8,800",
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
              color: Colors.indigo.shade700,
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
        _buildDetailRow("Code", "JPT/BPP (R2/0713/6/0023) 11/28", Icons.numbers_outlined),
        _buildDetailRow("Level", "Bachelor Degree", Icons.school_outlined),
        _buildDetailRow("Duration", "4 Years (Full-time)", Icons.timer_outlined),
        _buildDetailRow("Intake", "January & July", Icons.calendar_today_outlined),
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
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.indigo.shade700,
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
          Colors.indigo,
        ),
        const SizedBox(height: 12),
        _buildApplyButton(
          "Apply Now (International)",
          'https://www.unikl.edu.my/admission/international-students/undergraduate-international-admission/',
          Colors.teal,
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
          colors: [color.shade700, color.shade900],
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