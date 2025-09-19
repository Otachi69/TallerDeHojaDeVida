import 'package:flutter/material.dart';
import 'package:flutter_hoja_de_vida_/screen/acerca_de_mi.dart';
import 'package:flutter_hoja_de_vida_/screen/datosPersonales.dart';
import 'package:flutter_hoja_de_vida_/screen/home.dart';

class Estudios extends StatefulWidget {
  const Estudios({super.key});

  @override
  State<Estudios> createState() => _EstudiosState();
}

class _EstudiosState extends State<Estudios> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Estudios"),
        centerTitle: true,
      ),
       drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  "Menú de Opciones",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Inicio"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Menuprincipal())),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Panel de Usuario"),
              onTap: () {Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Datospersonales()));},
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Acerca de mi"),
              onTap: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AcercaDeMi()));
              },
            ),
            ListTile(
              leading: Icon(Icons.school),
              title: const Text("Estudios"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Estudios()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text("Salir"),
              onTap: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const Menuprincipal()));
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final est = estudios[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.school),
              title: Text("${est['nivel']} - ${est['institucion']}"),
              subtitle: Text("Año: ${est['año']}"),
            ),
          );
        },
      ),
    );
  }
}



final List<Map<String, String>> estudios = const [
    {"nivel": "Bachiller", "institucion": "Colegio Nacional", "año": "2010"},
    {"nivel": "Tecnólogo", "institucion": "SENA", "año": "2013"},
    {"nivel": "Profesión", "institucion": "Universidad Distrital", "año": "2017"},
    {"nivel": "Curso", "institucion": "Platzi", "año": "2019"},
    {"nivel": "Curso", "institucion": "Udemy", "año": "2020"},
    {"nivel": "Curso", "institucion": "Coursera", "año": "2021"},
    {"nivel": "Curso", "institucion": "Google Actívate", "año": "2022"},
    {"nivel": "Curso", "institucion": "LinkedIn Learning", "año": "2023"},
    {"nivel": "Curso", "institucion": "OpenBootcamp", "año": "2023"},
    {"nivel": "Curso", "institucion": "FreeCodeCamp", "año": "2024"},
    {"nivel": "Curso", "institucion": "Cisco Academy", "año": "2024"},
    {"nivel": "Curso", "institucion": "IBM Skills", "año": "2024"},
    {"nivel": "Curso", "institucion": "AWS Academy", "año": "2024"},
    {"nivel": "Curso", "institucion": "Oracle Academy", "año": "2024"},
    {"nivel": "Curso", "institucion": "HarvardX", "año": "2024"},
    {"nivel": "Curso", "institucion": "MIT OpenCourseWare", "año": "2024"},
    {"nivel": "Curso", "institucion": "Khan Academy", "año": "2024"},
    {"nivel": "Curso", "institucion": "Microsoft Learn", "año": "2024"},
    {"nivel": "Curso", "institucion": "Udacity", "año": "2024"},
    {"nivel": "Curso", "institucion": "Skillshare", "año": "2024"},
  ];