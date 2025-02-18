import 'package:flutter/material.dart';

class CourseCertificate extends StatelessWidget {
  const CourseCertificate({super.key, required Map<String, String> course});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.canvasColor,
      appBar: AppBar(
        backgroundColor: theme.canvasColor,
        title: const Text("Certificate"),
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16.0),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  " Congratulations! ",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0XFFFFCD00),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  "You have successfully completed the course!",
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: _downloadCertificate,
                  icon: const Icon(Icons.download),
                  label: const Text("Download Certificate"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _downloadCertificate() {
    // Add logic to download the certificate
    print("Downloading certificate...");
  }
}
