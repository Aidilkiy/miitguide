import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

class BachelorSystemSecurityPage extends StatelessWidget {
  const BachelorSystemSecurityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bachelor of Computer System Security",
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
            colors: [Colors.grey.shade300, Colors.blueGrey.shade50],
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
                      icon: Icons.security_outlined,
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
                      title: "Security Skills",
                      icon: Icons.shield_outlined,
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
          colors: [Colors.blueGrey.shade700, Colors.indigo.shade700],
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
                  Icons.security,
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
                      "Bachelor of Information Technology",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Computer System Security",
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
              "JPT/BPP (R3/481/6/0125) 11/28, MQA/FA14997",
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
            color: Colors.blueGrey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blueGrey.shade100),
          ),
          child: Text(
            "A comprehensive program designed to prepare professionals in Information Technology and Computer Security, focusing on developing leaders who are knowledgeable and competent in protecting digital assets and infrastructure.",
            style: GoogleFonts.poppins(
              fontSize: 15,
              height: 1.5,
              color: Colors.blueGrey.shade900,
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
          "Security Excellence",
          "Develop competent and innovative professionals for cybersecurity industry",
          Icons.security,
        ),
        _buildObjectiveItem(
          "Leadership Skills",
          "Foster effective leadership and communication abilities",
          Icons.people,
        ),
        _buildObjectiveItem(
          "Continuous Learning",
          "Promote lifelong learning in cybersecurity",
          Icons.school,
        ),
        _buildObjectiveItem(
          "Professional Ethics",
          "Build ethical and responsible security practitioners",
          Icons.verified_user,
        ),
        _buildObjectiveItem(
          "Industry Impact",
          "Enable participation in security and entrepreneurial activities",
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
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blueGrey.shade700),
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
          "Security Analysis",
          ["Computer Security Analyst", "Security Architect", "Vulnerability Assessment Analyst", "Security Consultant"],
          Icons.security,
        ),
        _buildCareerCategory(
          "Digital Forensics",
          ["Computer Forensic Analyst", "Digital Forensics Investigator", "Incident Handler", "Security Auditor"],
          Icons.search,
        ),
        _buildCareerCategory(
          "Security Management",
          ["Information Security Manager", "Security Officer", "Risk Manager", "Compliance Officer"],
          Icons.admin_panel_settings,
        ),
        _buildCareerCategory(
          "Network Security",
          ["Network Security Engineer", "Penetration Tester", "Security Operations Analyst", "Threat Intelligence Analyst"],
          Icons.lan,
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
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.blueGrey.shade400),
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
          color: Colors.blueGrey.shade700,
        ),
      ),
      backgroundColor: Colors.blueGrey.shade50,
    );
  }

  Widget _buildProgrammeStructureContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSemesterSection(
          "Semester 1",
          [
            "Discrete Mathematics for IT",
            "Fundamental English",
            "Professional English 1",
            "Principles of Computer Programming",
            "Co-Curriculum",
            "Falsafah dan Isu Semasa",
          ],
        ),
        _buildSemesterSection(
          "Semester 2",
          [
            "Professional English 2",
            "Object Oriented Programming",
            "Network Fundamentals",
            "Database Management Systems",
            "IT Security",
            "Computer Organization",
          ],
        ),
        _buildSemesterSection(
          "Semester 3",
          [
            "Network Routing and Switching",
            "Software Vulnerabilities and Exploitation",
            "Data Hiding and Encryption",
            "Operating System Administration",
            "Culture and Lifestyle in Malaysia",
          ],
        ),
        _buildSemesterSection(
          "Semester 4",
          [
            "Network Security",
            "Secure Software Development",
            "Operating System Security",
            "IT Project Management",
            "Industrial Revolution Technology",
            "Elective 1",
          ],
        ),
        _buildSemesterSection(
          "Semester 5",
          [
            "Final Year Project 1",
            "Cyber Forensics",
            "Innovation Management",
            "Foreign Language 1",
            "Mobile Ubiquitous Computing",
            "Elective 2",
            "Elective 3",
          ],
        ),
        _buildSemesterSection(
          "Semester 6",
          [
            "Final Year Project 2",
            "Technopreneurship",
            "Incident Handling and Response",
            "Information Security Management Systems",
            "Elective 4",
            "Foreign Language 2",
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
          Icon(Icons.circle, size: 8, color: Colors.blueGrey.shade400),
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
                "Core Security Skills",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.indigo.shade900,
                ),
              ),
              const SizedBox(height: 12),
              _buildSkillItem("Network Security & Cryptography"),
              _buildSkillItem("Digital Forensics & Incident Response"),
              _buildSkillItem("Security Architecture & Implementation"),
              _buildSkillItem("Vulnerability Assessment & Penetration Testing"),
              _buildSkillItem("Security Governance & Compliance"),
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
          Icon(Icons.shield, size: 16, color: Colors.indigo.shade700),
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
          "• Pass Matriculation/Foundation (CGPA 2.0) with credit in Mathematics at SPM\n• Pass STPM with Grade C (GP 2.0) in 2 subjects and credit in Mathematics at SPM\n• Diploma in Computer Science/IT/equivalent (CGPA 2.5) with credit in Mathematics at SPM\n• Other Diplomas (CGPA 2.5) may be admitted subject to assessment",
          Icons.school,
        ),
        _buildRequirementCard(
          "International Students",
          "• Complete 12 years of schooling\n• Pass High School Certificate/A-levels with min Grade C (60%) in 2 subjects\n• Min Grade C (60%) in Mathematics at Secondary School/O-level",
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
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blueGrey.shade700),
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
            "RM 9,000",
            "per semester",
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildFeeCard(
            "International",
            "RM 11,733",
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
              color: Colors.blueGrey.shade700,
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
        _buildDetailRow("Code", "JPT/BPP (R3/481/6/0125) 11/28", Icons.numbers_outlined),
        _buildDetailRow("Level", "Bachelor Degree", Icons.school_outlined),
        _buildDetailRow("Duration", "3 Years (Full-time)", Icons.timer_outlined),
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
              color: Colors.blueGrey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: Colors.blueGrey.shade700,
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
          Colors.blueGrey,
        ),
        const SizedBox(height: 12),
        _buildApplyButton(
          "Apply Now (International)",
          'https://www.unikl.edu.my/admission/international-students/undergraduate-international-admission/',
          Colors.indigo,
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