import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TinhBMIPage extends StatefulWidget {
  const TinhBMIPage({super.key});
  @override
  _TinhBMIPageState createState() => _TinhBMIPageState();
}

class _TinhBMIPageState extends State<TinhBMIPage> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  double _result = 0;
  String _status = '';

  void _calculate() {
    final h = double.tryParse(_heightController.text);
    final w = double.tryParse(_weightController.text);
    setState(() {
      if (h == null || w == null || h == 0) {
        _result = 0;
        _status = 'Vui lòng nhập số hợp lệ';
      } else {
        _result = w / (h * h);
        _status = _result < 18.5 ? 'Gầy' : (_result < 25 ? 'Bình thường' : (_result < 30 ? 'Thừa cân' : 'Béo phì'));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tính Chỉ Số BMI')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _heightController,
              decoration: const InputDecoration(labelText: 'Chiều cao (m)', prefixIcon: Icon(Icons.height)),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _weightController,
              decoration: const InputDecoration(labelText: 'Cân nặng (kg)', prefixIcon: Icon(Icons.monitor_weight)),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: _calculate, child: const Text('TÍNH TOÁN')),
            ),
            const SizedBox(height: 32),
            if (_status.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    Text('BMI: ${_result.toStringAsFixed(2)}', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
                    Text(_status, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }
}