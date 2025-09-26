import 'package:flutter/material.dart';

class KitGalleryScreen extends StatelessWidget {
  const KitGalleryScreen({super.key});

  final List<String> _imagePaths = const [
    'assets/images/image1.jpg',
    'assets/images/image2.jpg',
    'assets/images/image3.jpg',
  
  ];

  void _showImageDialog(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: Image.asset(imagePath, fit: BoxFit.cover),
          title: Text('Imagen: ${imagePath.split('/').last}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galería Local'),
      ),
      body: _imagePaths.isEmpty
          ? const Center(child: Text('No se encontraron imágenes en assets/images.'))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _imagePaths.length,
              itemBuilder: (context, index) {
                final imagePath = _imagePaths[index];
                return GestureDetector(
                  onTap: () => _showImageDialog(context, imagePath),
                  child: GridTile(
                    child: Image.asset(imagePath, fit: BoxFit.cover),
                  ),
                );
              },
            ),
    );
  }
}
