import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Animal {
  String name;
  String species;
  int age;

  Animal({required this.name, required this.species, required this.age});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Animal> animalList = [
    Animal(name: "Leo", species: "Lion", age: 5),
    Animal(name: "Ella", species: "Elephant", age: 10),
    Animal(name: "Milo", species: "Monkey", age: 3),
    Animal(name: "Zara", species: "Zebra", age: 4),
    Animal(name: "Pingu", species: "Penguin", age: 2),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Zoo Animal Info",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Zoo Animal Info'),
          backgroundColor: const Color.fromARGB(255, 200, 230, 201),
        ),
        body: ListView.builder(
          itemCount: animalList.length,
          itemBuilder: (context, index) {
            final animal = animalList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(animal.name[0]),
                  ),
                  title: Text(animal.name),
                  subtitle: Text('Species: ${animal.species}, Age: ${animal.age} yrs'),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Animal Info'),
                          content: Text("${animal.name} the ${animal.species} is now adopted! 🐾"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Adopt'),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${animal.name} (${animal.species}) selected"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
