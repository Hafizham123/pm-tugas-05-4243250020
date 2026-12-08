import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_05_4243250020/main.dart';

void main() {
  testWidgets('Perubahan ikon favorit setelah ditekan menampilkan ikon penuh dan SnackBar',
      (WidgetTester tester) async {
   
    await tester.pumpWidget(const UmkmKulinerApp());

    
    final tombolFavoritPertama = find.byIcon(Icons.favorite_border).first;
    expect(tombolFavoritPertama, findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    
    await tester.ensureVisible(tombolFavoritPertama);
    await tester.pumpAndSettle();

    
    await tester.tap(tombolFavoritPertama);
    await tester.pump();

    
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });
}