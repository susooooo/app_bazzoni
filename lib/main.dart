import 'package:flutter/material.dart';
// Rios Camacho Jesus Eduardo 
//Fonseca Lares Uriel Alejandro
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carrousel App',
      theme: ThemeData(
        primaryColor: Colors.blue
      ),
      home: const Carrousel(),
    );
  }
}

class Carrousel extends StatefulWidget {
  const Carrousel({super.key});

  @override
  State<Carrousel> createState() => CarrouselState();
}

class CarrouselState extends State<Carrousel> {
  int currentIndex = 0;

  final List<String> images = List.generate(3, (index) => 'assets/image${index + 1}.jpg');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink.shade50,
        title: const Text(
          "CARRUSEL DE IMAGENES",
           style: TextStyle(color: Colors.pink, fontSize: 30)
           ),
           
      ),
      body: ListView(
        children: [
          Card(
              child: Column(
                children: [
                  Text(
                    "IMAGEN ${currentIndex + 1}",
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(height: 10),
                  Image.asset(
                    images[currentIndex],
                    height: 400,
                    width: 300,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                  padding:const EdgeInsets.symmetric(horizontal: 20),
                  child: LinearProgressIndicator(
                    value: (currentIndex + 1) / images.length,
                    minHeight: 8,
                    backgroundColor: Colors.grey.shade300,
                    color: Colors.red,
                  ),
                  )
                ],
              )
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 145),
              child: Row(
                children: [
                TextButton(
                  onPressed: retrocederCarrousel,
                  child: const Text("Anterior"),
                  ),
                TextButton(
                  onPressed: avanzarCarrousel,
                  child: const Text("Siguiente"),
                ),
              ],
              ),
            )
          ],
        ),
      );
  }

  void avanzarCarrousel() {
    setState(() {
      currentIndex = (currentIndex + 1) % images.length;
    });
  }

  void retrocederCarrousel() {
    setState(() {
      currentIndex = (currentIndex - 1 + images.length) % images.length;
    });
  }
}