import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:project_uas/main.dart';

void main() {
  testWidgets('Menu awal dan Input Nama berjalan', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(find.text('BagiKelompok'), findsOneWidget);
    expect(find.text('0 nama terisi'), findsOneWidget);
    expect(find.text('Input Nama'), findsOneWidget);
    expect(find.text('Bagi Kelompok'), findsOneWidget);
    expect(find.text('Urutan Presentasi'), findsOneWidget);
    expect(find.text('Pengacak Nama'), findsOneWidget);
    expect(find.text('Bagi Pasangan'), findsOneWidget);

    await tester.tap(find.text('Bagi Kelompok'));
    await tester.pump();
    expect(find.text('Isi nama dulu sebelum memakai menu lain'), findsWidgets);

    await tester.tap(find.text('Input Nama'));
    await tester.pumpAndSettle();

    expect(find.text('Tulis satu nama di setiap baris.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Damsi\nRidhan\nNanda');
    await tester.pump();
    expect(find.text('3 nama terisi'), findsOneWidget);

    await tester.tap(find.text('Simpan Nama'));
    await tester.pumpAndSettle();

    expect(find.text('3 nama terisi'), findsOneWidget);
    expect(find.text('Nama siap dipakai di menu lain'), findsOneWidget);

    await tester.tap(find.text('Bagi Kelompok'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Menu Bagi Kelompok belum dibuat'), findsOneWidget);
  });
}
