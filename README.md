# Tugas Flutter Form, Column, dan Row

Nama Project:
latihan_flutter_form_layout_thahar

## Struktur Folder

```text
lib/
  main.dart
  form_page.dart
  column_page.dart
  row_page.dart
docs/
  screenshots/
    form_page.png
    column_page.png
    row_page.png
README.md
```

## Penjelasan

- main.dart menampilkan FormPage sebagai halaman utama.
- form_page.dart berisi Form, TextFormField, Button tanpa icon, dan Button dengan icon.
- column_page.dart berisi contoh layout Column.
- row_page.dart berisi contoh layout Row.

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Screenshot

Screenshot hasil tampilan disimpan di folder `docs/screenshots/`.

- `docs/screenshots/form_page.png`
- `docs/screenshots/column_page.png`
- `docs/screenshots/row_page.png`

## Kode Lengkap

### lib/main.dart

```dart
import 'package:flutter/material.dart';

import 'form_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Flutter Form Layout',
      home: FormPage(),
    );
  }
}
```

### lib/form_page.dart

```dart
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

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Form dikosongkan')),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil dikirim')),
      );
    }
  }

  void _openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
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
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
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
```

### lib/column_page.dart

```dart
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
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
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
```

### lib/row_page.dart

```dart
import 'package:flutter/material.dart';

class RowPage extends StatelessWidget {
  const RowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout Row'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          color: Colors.green,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.account_circle_outlined, size: 60, color: Colors.white),
              Icon(Icons.account_circle_outlined, size: 40, color: Colors.white),
              Icon(Icons.account_circle_outlined, size: 40, color: Colors.white),
              Icon(Icons.account_circle_outlined, size: 40, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
```
