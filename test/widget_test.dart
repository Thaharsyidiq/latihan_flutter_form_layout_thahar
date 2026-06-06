import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latihan_flutter_form_layout_thahar/main.dart';

void main() {
  testWidgets('FormPage tampil sebagai halaman utama', (tester) async {
    await tester.pumpWidget(const MainApp());

    expect(find.text('Form Page'), findsOneWidget);
    expect(find.text('Form Data Mahasiswa'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(3));
    expect(find.widgetWithText(ElevatedButton, 'Reset Form'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Kirim Data'), findsOneWidget);
  });
}
