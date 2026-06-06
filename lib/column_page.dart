import 'package:flutter/material.dart';

class ColumnPage extends StatelessWidget {
  const ColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout Column'),
        backgroundColor: Colors.amber,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.amber,
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.school, size: 70),
              SizedBox(height: 12),
              Text(
                'Contoh Layout Column',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Widget tersusun dari atas ke bawah'),
              SizedBox(height: 8),
              Text('Saya sedang praktik Flutter'),
              SizedBox(height: 8),
              Text('Layout ini memakai Column'),
            ],
          ),
        ),
      ),
    );
  }
}
