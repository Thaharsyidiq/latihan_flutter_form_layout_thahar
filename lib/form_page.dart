import 'package:flutter/material.dart';

import 'column_page.dart';
import 'row_page.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final namaController = TextEditingController();
  final npmController = TextEditingController();
  final jurusanController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    npmController.dispose();
    jurusanController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Field ini tidak boleh kosong';
    }
    return null;
  }

  void _resetForm() {
    namaController.clear();
    npmController.clear();
    jurusanController.clear();
    _formKey.currentState?.reset();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Form dikosongkan')));
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Data berhasil dikirim')));
    }
  }

  void _openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Page'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Form Data Mahasiswa',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateRequired,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: npmController,
                  decoration: const InputDecoration(
                    labelText: 'NPM',
                    prefixIcon: Icon(Icons.badge),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: _validateRequired,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: jurusanController,
                  decoration: const InputDecoration(
                    labelText: 'Jurusan',
                    prefixIcon: Icon(Icons.school),
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateRequired,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _resetForm,
                  child: const Text('Reset Form'),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim Data'),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => _openPage(const ColumnPage()),
                  icon: const Icon(Icons.view_column),
                  label: const Text('Lihat Layout Column'),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _openPage(const RowPage()),
                  icon: const Icon(Icons.table_rows),
                  label: const Text('Lihat Layout Row'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
