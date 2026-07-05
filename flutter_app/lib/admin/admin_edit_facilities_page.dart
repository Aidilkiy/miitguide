import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:miitguide/admin/floor_layout_page.dart';


class AdminEditFacilitiesPage extends StatefulWidget {
  const AdminEditFacilitiesPage({Key? key}) : super(key: key);

  @override
  _AdminEditFacilitiesPageState createState() => _AdminEditFacilitiesPageState();
}

class _AdminEditFacilitiesPageState extends State<AdminEditFacilitiesPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;
   final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  List<String> floors = [
    "Ground Floor - Lobby, Reception, Campus Shop",
    "1st Floor - Student Activities & Recreation",
    "2nd Floor - Multipurpose Lecture Hall",
    "3rd Floor - Academic Affair (MIIT), Marketing, Student Recruitment & Admission (MeSra), Student Development & Campus Lifestyle (SDCL)",
    "4th Floor - Teknoputra Division Corporate Branding Strategic & Communication Division (CBSCD)",
    "5th Floor - Lab",
    "6th Floor - Lab",
    "7th Floor - Lab",
    "8th Floor - Lab",
    "9th Floor - Lab",
    "10th Floor - Lab",
    "11th Floor - Lab",
    "12th Floor - Lab",
    "13th Floor - Surau",
    "14th Floor - Library",
    "15th Floor - Library",
    "16th Floor - URSB & MIIT",
    "17th Floor - IT Department",
    "18th Floor - Lab",
    "19th Floor - Lab",
    "20th Floor - Lab",
    "21st Floor - Lab",
    "22nd Floor - Institute Of Post Graduate Studies Center For Research & Innovation",
    "23rd Floor - Unikl International Office (UIO) Center For Postgraduate Studies (CPS)",
    "24th Floor - Center For Instructional Technology & Curriculum (CITC)",
    "25th Floor - MIIT Office",
    "26th Floor - Industrial Linkages Division (ILD), Center For Advancement & Continuing Education (ACE), Center For Quality Assurance (CQA), Accreditation Of Prior Experiential Learning (APEL)",
    "27th Floor - Human Capital Division",
    "28th Floor - Group Finance Procurement Division",
    "29th Floor - Senate Meeting Room, Transit Office, Banquet Hall",
    "30th Floor - Infrastructure & Facilities Management Division (IFMD), Corporate Communication Department",
    "31st Floor - President Wing Secretarial & Legal Department"
  ];

  Future<void> _uploadImage(String floorName) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        File file = File(pickedFile.path);
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();

        // Start uploading the file
        TaskSnapshot snapshot = await _storage.ref().child('facilities/$floorName/$fileName').putFile(file);
        String downloadURL = await snapshot.ref.getDownloadURL();

        // Prompt user for a description
        String? description = await _getDescription();

        // Save image URL, description, and timestamp to Firestore
        await _firestore.collection('facilities').doc(floorName).collection('images').add({
          'imageURL': downloadURL,
          'description': description ?? 'No description',
          'date': Timestamp.now(), // Store the current date and time
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Image uploaded successfully!")),
        );
      }
    } catch (e) {
      print("Error uploading image: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload failed: $e")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<String?> _getDescription() async {
    String? description;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add Description",
         style: TextStyle(color: Colors.black),
         ),
        content: TextField(
          onChanged: (value) {
            description = value;
          },
          decoration: InputDecoration(hintText: "Enter description"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Save",
             style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ),
    );
    return description;
  }

  Future<void> _editImage(String floorName, String docId, String currentDescription) async {
    String? newDescription = await _getDescription();

    if (newDescription != null) {
      _firestore.collection('facilities').doc(floorName).collection('images').doc(docId).update({'description': newDescription});
    }
  }

  Future<void> _deleteImage(String floorName, String docId, String imageURL) async {
    try {
      await _storage.refFromURL(imageURL).delete(); // Delete from Firebase Storage
      await _firestore.collection('facilities').doc(floorName).collection('images').doc(docId).delete(); // Delete from Firestore
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Image deleted successfully!")),
      );
    } catch (e) {
      print("Error deleting image: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error deleting image: $e")),
      );
    }
  }

  String _formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredFloors = floors.where((floor) =>
      floor.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "Facilities Management",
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
      body: Column(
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
                  "Select Floor",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    style: GoogleFonts.poppins(),
                    decoration: InputDecoration(
                      hintText: "Search floor...",
                      prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(15),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredFloors.length,
              itemBuilder: (context, index) {
                String floorName = filteredFloors[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    title: Text(
                      floorName.split(" - ")[0],
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    subtitle: Text(
                      floorName.contains(" - ") 
                        ? floorName.split(" - ")[1] 
                        : "",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: Colors.purple.shade400,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FloorLayoutPage(
                            floorName: floorName,
                             isAdmin: true,
                          ),
                        ),
                      );
                    },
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