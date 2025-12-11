import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:mouqawel_app/widgets/CustomLine2.dart';
import 'package:mouqawel_app/widgets/models/CustomGreyLine.dart';
import 'package:mouqawel_app/widgets/sponsors_carousel.dart';
import 'dart:io'; // Needed to work with files
import 'package:path_provider/path_provider.dart'; // Import this for getApplicationDocumentsDirectory
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart'; // Import the Syncfusion PDF Viewer

class PrixDetails extends StatefulWidget {
  const PrixDetails({super.key});

  @override
  State<PrixDetails> createState() => _PrixDetailsState();
}

class _PrixDetailsState extends State<PrixDetails> {
  String? localPdfPath;
  bool isReady = false;

  @override
  void initState() {
    super.initState();
    _loadPdfFromAssets(); // Load the PDF when the widget is created
  }

  // Load the PDF from assets and store it in the device's local storage
  Future<void> _loadPdfFromAssets() async {
    try {
      final ByteData bytes = await rootBundle
          .load('assets/pdf/chahrazed.pdf'); // Path to your PDF in assets
      final Directory dir = await getApplicationDocumentsDirectory();
      final File file = File("${dir.path}/chahrazed.pdf");

      await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
      setState(() {
        localPdfPath = file.path; // Set the local PDF path
        isReady = true; // Mark the PDF as ready to be viewed
      });
    } catch (e) {
      print("Error loading PDF: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "Prix des matériaux Janvier 2024 - Mars 2024",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
              // Check if the PDF is ready
              if (localPdfPath != null && isReady)
                SizedBox(
                  height:
                      400, // You can adjust the height according to your needs
                  child: SfPdfViewer.file(
                    File(localPdfPath!),
                    onDocumentLoadFailed:
                        (PdfDocumentLoadFailedDetails details) {
                      print("Failed to load PDF: ${details.error}");
                    },
                    // Other functionalities can be added here
                    canShowScrollHead: true, // Show scroll head
                    enableDoubleTapZooming: true, // Enable double-tap to zoom
                    enableDocumentLinkAnnotation:
                        true, // Enable links in the PDF
                  ),
                )
              else
                const Center(child: CircularProgressIndicator()),
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Partager :",
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              Row(children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/images/facebook.png',
                      width: 40, height: 40),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/images/twitter.png',
                      width: 40, height: 40),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/images/linkedin.png',
                      width: 40, height: 40),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/images/whatsapp.png',
                      width: 40, height: 40),
                ),
              ]),
              const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Customgreyline(),
              ),
              Center(
                child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Nos sponsors",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        ),
                        const Padding(
                          padding:
                              EdgeInsets.only(top: 8.0, right: 15, left: 15),
                          child: CustomLine2(),
                        ),
                        Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(width: 0.3, color: Colors.grey),
                          ),
                          child: const Padding(
                              padding: EdgeInsets.all(20),
                              child: SponsorsCarousel()),
                        ),
                      ],
                    )),
              ), // Loading indicator while the PDF loads
            ],
          ),
        ),
      ),
    );
  }
}
