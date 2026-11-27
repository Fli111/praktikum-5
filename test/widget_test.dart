import 'package:flutter_test/flutter_test.dart';

import 'package:praktikum_5/main.dart';

void main() {
  testWidgets('Form input fields and validation test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify all form fields exist
    expect(find.text('Nama Mahasiswa *'), findsOneWidget);
    expect(find.text('NIM *'), findsOneWidget);
    expect(find.text('Lokasi *'), findsOneWidget);
    expect(find.text('Mata Kuliah *'), findsOneWidget);
    expect(find.text('Keterangan Kehadiran *'), findsOneWidget);
    expect(find.text('Simpan ke Firebase'), findsOneWidget);

    // Tap the 'Simpan ke Firebase' button without filling fields to test validation
    await tester.tap(find.text('Simpan ke Firebase'));
    await tester.pumpAndSettle();

    // Verify that validation error messages appear
    expect(find.text('Nama wajib diisi'), findsOneWidget);
    expect(find.text('NIM wajib diisi'), findsOneWidget);
    expect(find.text('Lokasi wajib diisi'), findsOneWidget);
    expect(find.text('Mata Kuliah wajib diisi'), findsOneWidget);
    expect(find.text('Keterangan Kehadiran wajib dipilih'), findsOneWidget);
  });
}
