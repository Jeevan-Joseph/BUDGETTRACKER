import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

class MultipleImagePicker extends StatefulWidget {
  @override
  _MultipleImagePickerState createState() => _MultipleImagePickerState();
}

class _MultipleImagePickerState extends State<MultipleImagePicker> {
  List<Uint8List> _selectedImages = [];

  Future<void> _pickImages() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
      allowCompression: true,
    );

    if (result != null) {
      for (PlatformFile file in result.files) {
        if (file.bytes != null) {
          // Resize the image to a reasonable size (e.g., 300x300)
          final resizedImage = img.decodeImage(file.bytes!)!;
          final resizedImageBytes =
              Uint8List.fromList(img.encodeJpg(resizedImage));
          setState(() {
            _selectedImages.add(resizedImageBytes);
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Multiple Image Picker'),
      ),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: _pickImages,
            child: Text('Pick Images'),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemCount: _selectedImages.length,
              itemBuilder: (context, index) {
                return Image.memory(_selectedImages[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
