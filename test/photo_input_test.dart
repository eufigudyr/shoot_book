import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoot_book/core/widgets/cards/prop_card.dart';
import 'package:shoot_book/core/widgets/cards/participant_card.dart';
import 'package:shoot_book/core/widgets/inputs/photo_input.dart';

void main() {
  testWidgets('shows the add-photo prompt for an empty URL', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PhotoUploadField(imageUrl: '', onTap: () {}),
        ),
      ),
    );

    expect(find.text('+ Add Photo'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('removing a photo restores the prompt without adding a photo', (
    tester,
  ) async {
    String? imageUrl = 'https://example.com/photo.jpg';
    var addTapped = false;
    var removeTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => PhotoUploadField(
              imageUrl: imageUrl,
              onTap: () {
                addTapped = true;
                setState(() {
                  imageUrl = 'https://example.com/new-photo.jpg';
                });
              },
              onRemove: () {
                removeTapped = true;
                setState(() {
                  imageUrl = null;
                });
              },
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(removeTapped, isTrue);
    expect(addTapped, isFalse);
    expect(find.text('+ Add Photo'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('prop card uses its placeholder when the image URL is empty', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PropCard(
            title: 'Prop',
            description: 'Description',
            quantity: 1,
            imageUrl: '',
          ),
        ),
      ),
    );

    expect(find.byType(Image), findsNothing);
  });

  testWidgets('participant card falls back to initials without a photo', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ParticipantCard(
            name: 'Alex Morgan',
            role: 'Model',
            description: '',
            contact: '',
            avatarColor: Colors.blue,
            imageUrl: '',
          ),
        ),
      ),
    );

    expect(find.text('AM'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
