import 'package:flutter/material.dart';

class Catalog extends StatefulWidget {
  const Catalog({Key? key}) : super(key: key);

  @override
  State<Catalog> createState() => _CatalogState();
}

class _CatalogState extends State<Catalog> {
  final List<String> _imagePaths = [
    'assets/1.png',
    'assets/2.png',
    'assets/3.png',
    'assets/4.png',
    'assets/5.png',
    'assets/6.png',
    'assets/11.png',
    'assets/12.png',
    'assets/13.png',
    'assets/14.png',
    'assets/15.png',
    'assets/16.png',
    'assets/17.png',
    'assets/18.png',
    'assets/19.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "My Catalog",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        leadingWidth: 60,
        // Other properties of AppBar can be added here
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8.0), // Add padding around the grid
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // Number of columns in the grid
          crossAxisSpacing: 15.0, // Space between columns
          mainAxisSpacing: 10.0, // Space between rows
        ),
        itemCount: _imagePaths.length,
        itemBuilder: (context, index) {
          return _buildImage(_imagePaths[index], index);
        },
      ),
    );
  }

  Widget _buildImage(String assetPath, int index) {
    return GestureDetector(
      onTap: () {
        _onImageTap(assetPath); // Pass the actual image path
      },
      child: Card(
        elevation: 15.0, // Add shadow to the card
        child: Image.asset(
          assetPath,
          fit: BoxFit.fill, // Adjust image to cover the box
        ),
      ),
    );
  }

  void _onImageTap(String assetPath) {
    // Show a dialog with the image and additional information
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('The Product'),
          content: Column(
            mainAxisSize: MainAxisSize.min, // Adjust to fit the content
            children: <Widget>[
              Image.asset(
                assetPath,
                fit: BoxFit.fill,
                width: 250, // Adjust as needed
                height: 250, // Adjust as needed
              ),
              const SizedBox(height: 16), // Space between image and text
              const Text('Available quantity'),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }
}
