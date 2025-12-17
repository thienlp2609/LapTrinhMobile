import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SendFeedbackPage extends StatefulWidget {
  const SendFeedbackPage({super.key});
  @override
  _SendFeedbackPageState createState() => _SendFeedbackPageState();
}

class _SendFeedbackPageState extends State<SendFeedbackPage> {
  final _nameController = TextEditingController();
  final _contentController = TextEditingController();
  int _rating = 5;
  XFile? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final f = await _picker.pickImage(source: ImageSource.gallery);
    if (f != null) setState(() => _image = f);
  }

  void _submit() {
    if (_nameController.text.isEmpty || _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vui lòng điền đủ thông tin'), backgroundColor: Colors.red));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gửi thành công!'), backgroundColor: Colors.green));
    _nameController.clear();
    _contentController.clear();
    setState(() => _image = null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gửi Phản Hồi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: 'Họ và tên', prefixIcon: Icon(Icons.person))),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              value: _rating,
              decoration: const InputDecoration(labelText: 'Đánh giá', prefixIcon: Icon(Icons.star)),
              items: [1, 2, 3, 4, 5].map((e) => DropdownMenuItem(value: e, child: Text('$e Sao'))).toList(),
              onChanged: (v) => setState(() => _rating = v!),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contentController,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Nội dung', alignLabelWithHint: true),
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickImage,
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _image == null
                    ? const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_photo_alternate, size: 40, color: Colors.grey), Text("Chọn ảnh (nếu có)")])
                    : ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(_image!.path), fit: BoxFit.cover)),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _submit, child: const Text('GỬI PHẢN HỒI')),
          ],
        ),
      ),
    );
  }
}