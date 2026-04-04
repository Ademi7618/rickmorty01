import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final _random = Random();

final currentImageProvider = StateProvider<String>((ref) {
  const catUrl =
      "https://www.aaha.org/wp-content/uploads/2024/09/kitten-lying-in-blanket.jpg";
  const dogUrl =
      "https://petglobals.com/imagesaver/form/big/de0s95o0nub5jffd7soz_1687716392.jpg";
  const squirrelUrl =
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6zP2uXCATv9kOWxhID-UX6V9QTPUADQq5CQ&s";

  final animalsList = [catUrl, dogUrl, squirrelUrl];
  return animalsList.random()!;
});

class CounterRiverpod extends ConsumerWidget {
  const CounterRiverpod({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const catUrl =
        "https://www.aaha.org/wp-content/uploads/2024/09/kitten-lying-in-blanket.jpg";
    const dogUrl =
        "https://petglobals.com/imagesaver/form/big/de0s95o0nub5jffd7soz_1687716392.jpg";
    const squirrelUrl =
        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ6zP2uXCATv9kOWxhID-UX6V9QTPUADQq5CQ&s";

    final animalsList = [catUrl, dogUrl, squirrelUrl];

    final currentImage = ref.watch(currentImageProvider);

    void guessAnimal(String selectedAnimal) {
      if (selectedAnimal == currentImage) {
        youRightMessage(context);
      } else {
        yourWrongMessade(context);
      }
    }

    void shuffleImage() {
      ref.read(currentImageProvider.notifier).state =
          animalsList.random()!;
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CachedNetworkImage(imageUrl: currentImage),

            Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                    onPressed: () {
                      guessAnimal(catUrl);
                    },
                    child: Text('Cat', style: TextStyle(fontSize: 50))),

                ElevatedButton(
                    onPressed: () {
                      guessAnimal(dogUrl);
                    },
                    child: Text('Dog', style: TextStyle(fontSize: 50))),

                ElevatedButton(
                    onPressed: () {
                      guessAnimal(squirrelUrl);
                    },
                    child: Text('Squirrel',style: TextStyle(fontSize: 50))),
              ],
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: shuffleImage,
              child: Text('Shuffle', style: TextStyle(fontSize: 30)),
            )
          ],
        ),
      ),
    );
  }

  void yourWrongMessade(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('You wrong'),
      duration: Duration(milliseconds: 500),
      backgroundColor: Colors.red,
    ));
  }

  void youRightMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('You right'),
      duration: Duration(milliseconds: 500),
      backgroundColor: Colors.green,
    ));
  }
}

extension on List<String> {
  String? random() {
    return isEmpty ? null : this[_random.nextInt(length)];
  }
}