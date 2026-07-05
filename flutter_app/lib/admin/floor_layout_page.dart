// floor_layout_page.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';

// Model class for layout points
class LayoutPoint {
  final String id;
  final Offset position;
  final String label;
  final double fontSize;
  final bool isVertical;
  final Color backgroundColor;
  final Color textColor;

  LayoutPoint({
    required this.id,
    required this.position,
    required this.label,
    this.fontSize = 14,
    this.isVertical = false,
    this.backgroundColor = Colors.white,
    this.textColor = Colors.black87,
  });

  LayoutPoint copyWith({
    String? id,
    Offset? position,
    String? label,
    double? fontSize,
    bool? isVertical,
    Color? backgroundColor,
    Color? textColor,
  }) {
    return LayoutPoint(
      id: id ?? this.id,
      position: position ?? this.position,
      label: label ?? this.label,
      fontSize: fontSize ?? this.fontSize,
      isVertical: isVertical ?? this.isVertical,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textColor: textColor ?? this.textColor,
    );
  }
}

class FloorLayoutPage extends StatefulWidget {
  final String floorName;
  final bool isAdmin;
  
  const FloorLayoutPage({
    Key? key, 
    required this.floorName,
    this.isAdmin = false,
  }) : super(key: key);

  @override
  _FloorLayoutPageState createState() => _FloorLayoutPageState();
}

class _FloorLayoutPageState extends State<FloorLayoutPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _layoutKey = GlobalKey();
  
  String? layoutImageUrl;
  List<LayoutPoint> layoutPoints = [];
  bool isAddingPoint = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadLayoutData();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadLayoutData() async {
    try {
      final layoutDoc = await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .get();

      if (layoutDoc.exists) {
        setState(() {
          layoutImageUrl = layoutDoc.data()?['layoutImageUrl'];
        });

        final pointsSnapshot = await _firestore
            .collection('floor_layouts')
            .doc(widget.floorName)
            .collection('points')
            .get();

        setState(() {
          layoutPoints = pointsSnapshot.docs.map((doc) => LayoutPoint(
            id: doc.id,
            position: Offset(
              doc.data()['x'].toDouble(),
              doc.data()['y'].toDouble(),
            ),
            label: doc.data()['label'],
            fontSize: doc.data()['fontSize']?.toDouble() ?? 14,
            isVertical: doc.data()['isVertical'] ?? false,
            backgroundColor: Color(doc.data()['backgroundColor'] ?? Colors.white.value),
            textColor: Color(doc.data()['textColor'] ?? Colors.black87.value),
          )).toList();
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading layout: $e')),
      );
    }
  }
  Future<void> _uploadLayoutImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;

      setState(() => _isLoading = true);
      File file = File(pickedFile.path);
      String fileName = '${widget.floorName}_layout';
      
      final uploadTask = await _storage
          .ref()
          .child('layouts/$fileName')
          .putFile(file);

      final downloadURL = await uploadTask.ref.getDownloadURL();

      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .set({
        'layoutImageUrl': downloadURL,
        'lastUpdated': Timestamp.now(),
      });

      setState(() {
        layoutImageUrl = downloadURL;
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Layout uploaded successfully')),
      );
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error uploading layout: $e')),
      );
    }
  }

  Future<void> _uploadPointImage(LayoutPoint point) async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return;

      setState(() => _isLoading = true);
      File file = File(pickedFile.path);
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      
      final uploadTask = await _storage
          .ref()
          .child('layouts/${widget.floorName}/points/${point.id}/$fileName')
          .putFile(file);

      final downloadURL = await uploadTask.ref.getDownloadURL();
      
      String? description = await _getImageDescription();

      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .collection('images')
          .add({
        'imageUrl': downloadURL,
        'description': description ?? 'No description',
        'uploadedAt': Timestamp.now(),
      });

      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Image uploaded successfully')),
      );
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error uploading image: $e')),
      );
    }
  }

  Future<String?> _getImageDescription() async {
    String? description;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Image Description'),
        content: TextField(
          decoration: InputDecoration(hintText: 'Enter image description'),
          onChanged: (value) => description = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Save'),
          ),
        ],
      ),
    );
    return description;
  }

  Future<void> _updatePointPosition(LayoutPoint point, Offset newPosition) async {
    try {
      final RenderBox layoutBox = _layoutKey.currentContext!.findRenderObject() as RenderBox;
      final layoutPosition = layoutBox.localToGlobal(Offset.zero);
      
      final double scrollOffset = _scrollController.offset;
      final relativeX = newPosition.dx - layoutPosition.dx;
      final relativeY = newPosition.dy - layoutPosition.dy + scrollOffset;

      final layoutSize = layoutBox.size;
      final clampedX = relativeX.clamp(0.0, layoutSize.width);
      final clampedY = relativeY.clamp(0.0, layoutSize.height);

      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .update({
        'x': clampedX,
        'y': clampedY,
      });

      setState(() {
        final index = layoutPoints.indexWhere((p) => p.id == point.id);
        if (index != -1) {
          layoutPoints[index] = LayoutPoint(
            id: point.id,
            position: Offset(clampedX, clampedY),
            label: point.label,
            fontSize: point.fontSize,
            isVertical: point.isVertical,
            backgroundColor: point.backgroundColor,
            textColor: point.textColor,
          );
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating position: $e')),
      );
    }
  }
  Future<void> _addLayoutPoint(Offset position) async {
    try {
      final label = await _getPointLabel();
      if (label == null) return;

      // Create the point in Firestore
      final docRef = await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .add({
        'x': position.dx,
        'y': position.dy,
        'label': label,
        'fontSize': 14.0,
        'isVertical': false,
        'backgroundColor': Colors.white.value,
        'textColor': Colors.black87.value,
        'createdAt': Timestamp.now(),
      });

      // Create the new point object
      final newPoint = LayoutPoint(
        id: docRef.id,
        position: position,
        label: label,
      );

      setState(() {
        layoutPoints.add(newPoint);
      });

      // Show dialog asking if user wants to add images
      if (!mounted) return;
      
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Add Images',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Would you like to add images to this point?',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Later'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[600],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _uploadPointImage(newPoint);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade400,
              ),
              child: Text('Add Images Now'),
            ),
          ],
        ),
      );

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding point: $e')),
      );
    }
  }

  Future<String?> _getPointLabel() async {
    String? label;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Add Label',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        content: TextField(
          decoration: InputDecoration(
            hintText: 'Enter location label',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          style: GoogleFonts.poppins(),
          onChanged: (value) => label = value,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
            style: TextButton.styleFrom(
              foregroundColor: Colors.grey[600],
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple.shade400,
            ),
            child: Text('Save'),
          ),
        ],
      ),
    );
    return label;
  }

  Future<void> _showPointStyleOptions(LayoutPoint point) async {
    double newFontSize = point.fontSize;
    bool newIsVertical = point.isVertical;
    Color newBackgroundColor = point.backgroundColor;
    Color newTextColor = point.textColor;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            'Customize Label Style',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Container(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Font size slider
                  Text(
                    'Font Size',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  Slider(
                    value: newFontSize,
                    min: 10,
                    max: 24,
                    divisions: 14,
                    label: newFontSize.round().toString(),
                    onChanged: (value) {
                      setState(() => newFontSize = value);
                    },
                    activeColor: Colors.purple.shade400,
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Orientation switch
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Vertical Text',
                        style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                      ),
                      Switch(
                        value: newIsVertical,
                        onChanged: (value) {
                          setState(() => newIsVertical = value);
                        },
                        activeColor: Colors.purple.shade400,
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  // Background color picker
                  Text(
                    'Background Color',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Colors.white,
                        Colors.purple.shade100,
                        Colors.blue.shade100,
                        Colors.green.shade100,
                        Colors.orange.shade100,
                      ].map((color) => GestureDetector(
                        onTap: () => setState(() => newBackgroundColor = color),
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(
                              color: newBackgroundColor == color
                                  ? Colors.purple.shade400
                                  : Colors.grey.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      )).toList(),
                    ),
                  ),

                  SizedBox(height: 16),

                  // Text color picker
                  Text(
                    'Text Color',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Colors.black87,
                        Colors.purple.shade700,
                        Colors.blue.shade700,
                        Colors.green.shade700,
                        Colors.orange.shade700,
                      ].map((color) => GestureDetector(
                        onTap: () => setState(() => newTextColor = color),
                        child: Container(
                          margin: EdgeInsets.only(right: 8),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: color,
                            border: Border.all(
                              color: newTextColor == color
                                  ? Colors.purple.shade400
                                  : Colors.grey.shade300,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      )).toList(),
                    ),
                  ),

                  SizedBox(height: 24),

                  // Preview
                  Text(
                    'Preview',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 12),
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: newBackgroundColor.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.purple.shade200,
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: RotatedBox(
                        quarterTurns: newIsVertical ? 1 : 0,
                        child: Text(
                          point.label,
                          style: GoogleFonts.poppins(
                            fontSize: newFontSize,
                            fontWeight: FontWeight.w500,
                            color: newTextColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[600],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _updatePointStyle(
                  point,
                  newFontSize,
                  newIsVertical,
                  newBackgroundColor,
                  newTextColor,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade400,
              ),
              child: Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> _updatePointStyle(
    LayoutPoint point,
    double fontSize,
    bool isVertical,
    Color backgroundColor,
    Color textColor,
  ) async {
    try {
      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .update({
        'fontSize': fontSize,
        'isVertical': isVertical,
        'backgroundColor': backgroundColor.value,
        'textColor': textColor.value,
      });

      setState(() {
        final index = layoutPoints.indexWhere((p) => p.id == point.id);
        if (index != -1) {
          layoutPoints[index] = point.copyWith(
            fontSize: fontSize,
            isVertical: isVertical,
            backgroundColor: backgroundColor,
            textColor: textColor,
          );
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating style: $e')),
      );
    }
  }

  void _handleLayoutTap(TapDownDetails details) {
    if (!widget.isAdmin || !isAddingPoint) return;
    
    final RenderBox box = _layoutKey.currentContext!.findRenderObject() as RenderBox;
    final position = box.globalToLocal(details.globalPosition);
    
    _addLayoutPoint(position);
  }

  Future<void> _showPointOptions(LayoutPoint point) async {
    if (widget.isAdmin) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            point.label,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.format_size, color: Colors.purple.shade400),
                title: Text(
                  'Customize Style',
                  style: GoogleFonts.poppins(),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showPointStyleOptions(point);
                },
              ),
              ListTile(
                leading: Icon(Icons.add_photo_alternate, color: Colors.purple.shade400),
                title: Text(
                  'Upload Image',
                  style: GoogleFonts.poppins(),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _uploadPointImage(point);
                },
              ),
              ListTile(
                leading: Icon(Icons.image, color: Colors.purple.shade400),
                title: Text(
                  'View Images',
                  style: GoogleFonts.poppins(),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showPointImages(point);
                },
              ),
              ListTile(
                leading: Icon(Icons.edit, color: Colors.purple.shade400),
                title: Text(
                  'Edit Label',
                  style: GoogleFonts.poppins(),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  final newLabel = await _getPointLabel();
                  if (newLabel != null) {
                    _updatePointLabel(point, newLabel);
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text(
                  'Delete Point',
                  style: GoogleFonts.poppins(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _deletePoint(point);
                },
              ),
            ],
          ),
        ),
      );
    } else {
      _showPointImages(point);
    }
  }

  Future<void> _updatePointLabel(LayoutPoint point, String newLabel) async {
    try {
      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .update({'label': newLabel});

      setState(() {
        final index = layoutPoints.indexWhere((p) => p.id == point.id);
        if (index != -1) {
          layoutPoints[index] = point.copyWith(label: newLabel);
        }
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating label: $e')),
      );
    }
  }

  Future<void> _deletePoint(LayoutPoint point) async {
    try {
      // Show confirmation dialog
      bool? confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
            'Delete Point',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to delete this point and all its images?',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Cancel'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[600],
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text('Delete'),
            ),
          ],
        ),
      );

      if (confirm != true) return;

      // Delete all images
      final imagesSnapshot = await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .collection('images')
          .get();

      for (var doc in imagesSnapshot.docs) {
        await _storage.refFromURL(doc.data()['imageUrl']).delete();
        await doc.reference.delete();
      }

      // Delete the point
      await _firestore
          .collection('floor_layouts')
          .doc(widget.floorName)
          .collection('points')
          .doc(point.id)
          .delete();

      setState(() {
        layoutPoints.removeWhere((p) => p.id == point.id);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Point deleted successfully',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error deleting point: $e',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  Future<void> _showPointImages(LayoutPoint point) async {
    final imagesSnapshot = await _firestore
        .collection('floor_layouts')
        .doc(widget.floorName)
        .collection('points')
        .doc(point.id)
        .collection('images')
        .orderBy('uploadedAt', descending: true)
        .get();

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.9,
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                point.label,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              if (imagesSnapshot.docs.isEmpty)
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(
                        Icons.image_not_supported_outlined,
                        size: 48,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'No images available',
                        style: GoogleFonts.poppins(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              else
                Container(
                  height: 300,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: imagesSnapshot.docs.length,
                    itemBuilder: (context, index) {
                      final imageData = imagesSnapshot.docs[index].data();
                      return Padding(
                        padding: EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Container(
                              height: 200,
                              width: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  imageData['imageUrl'],
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded / 
                                              loadingProgress.expectedTotalBytes!
                                            : null,
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.purple.shade400,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: 200,
                              child: Text(
                                imageData['description'] ?? 'No description',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade400,
                  padding: EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Close',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPointLabel(LayoutPoint point, bool isDragging) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDragging 
            ? Colors.purple.shade400.withOpacity(0.9)
            : point.backgroundColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.purple.shade200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () => _showPointOptions(point),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.isAdmin)
              Icon(
                Icons.drag_indicator,
                size: 16,
                color: isDragging ? Colors.white : Colors.grey,
              ),
            RotatedBox(
              quarterTurns: point.isVertical ? 1 : 0,
              child: Text(
                point.label,
                style: GoogleFonts.poppins(
                  fontSize: point.fontSize,
                  fontWeight: FontWeight.w500,
                  color: isDragging ? Colors.white : point.textColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.floorName} Layout',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.purple.shade400,
        elevation: 0,
        centerTitle: true,
        actions: [
          if (widget.isAdmin)
            IconButton(
              icon: Icon(Icons.add_photo_alternate),
              onPressed: _uploadLayoutImage,
            ),
        ],
      ),
      floatingActionButton: widget.isAdmin ? FloatingActionButton(
        onPressed: () {
          setState(() {
            isAddingPoint = !isAddingPoint;
          });
        },
        backgroundColor: Colors.purple.shade400,
        child: Icon(isAddingPoint ? Icons.close : Icons.add_location),
      ) : null,
      body: Stack(
        children: [
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.purple.shade400),
                ),
              ),
            ),
          if (layoutImageUrl == null)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image_not_supported,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No layout available',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  if (widget.isAdmin)
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: ElevatedButton.icon(
                        onPressed: _uploadLayoutImage,
                        icon: Icon(Icons.upload),
                        label: Text('Upload Layout'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple.shade400,
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            )
          else
            SingleChildScrollView(
              controller: _scrollController,
              child: GestureDetector(
                onTapDown: _handleLayoutTap,
                child: Container(
                  key: _layoutKey,
                  child: Stack(
                    children: [
                      // Base layout image
                      Image.network(
                        layoutImageUrl!,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                      // Draggable points
                      ...layoutPoints.map((point) => Positioned(
                        left: point.position.dx,
                        top: point.position.dy,
                        child: widget.isAdmin
                            ? Draggable<LayoutPoint>(
                                feedback: _buildPointLabel(point, true),
                                childWhenDragging: Container(),
                                data: point,
                                onDragEnd: (details) {
                                  _updatePointPosition(point, details.offset);
                                },
                                child: _buildPointLabel(point, false),
                              )
                            : GestureDetector(
                                onTap: () => _showPointImages(point),
                                child: _buildPointLabel(point, false),
                              ),
                      )),
                      // Add point instruction
                      if (widget.isAdmin && isAddingPoint)
                        Positioned(
                          top: 16,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.purple.shade400,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                'Tap anywhere to add a point',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
