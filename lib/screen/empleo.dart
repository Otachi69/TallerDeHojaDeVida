import 'package:flutter/material.dart';
import 'package:flutter_hoja_de_vida_/screen/acerca_de_mi.dart';
import 'package:flutter_hoja_de_vida_/screen/datosPersonales.dart';
import 'package:flutter_hoja_de_vida_/screen/estudios.dart';
import 'package:flutter_hoja_de_vida_/screen/home.dart';

class Empleo extends StatefulWidget {
  const Empleo({super.key});

  @override
  State<Empleo> createState() => _EmpleoState();
}

class _EmpleoState extends State<Empleo> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      appBar: AppBar(
        title: const Text("Empleos"),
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
              title: const Text("Acerca de"),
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
        itemCount: empleos.length,
        itemBuilder: (context, index) {
          final emp = empleos[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.work),
              title: Text("${emp['cargo']} - ${emp['empresa']}"),
              subtitle: Text("Año: ${emp['año']}"),
            ),
          );
        },
      ),
    );
  }
}




  final List<Map<String, String>> empleos = const [
    {"cargo": "Auxiliar Administrativo", "empresa": "Almacenes Éxito", "año": "2015"},
    {"cargo": "Técnico en Sistemas", "empresa": "Claro", "año": "2016"},
    {"cargo": "Soporte Técnico", "empresa": "Movistar", "año": "2017"},
    {"cargo": "Analista de Datos", "empresa": "Banco de Bogotá", "año": "2018"},
    {"cargo": "Desarrollador Junior", "empresa": "SENA", "año": "2019"},
    {"cargo": "Desarrollador Web", "empresa": "Globant", "año": "2020"},
    {"cargo": "Ingeniero de Software", "empresa": "Rappi", "año": "2021"},
    {"cargo": "Consultor IT", "empresa": "Accenture", "año": "2021"},
    {"cargo": "Líder de Proyecto", "empresa": "IBM", "año": "2022"},
    {"cargo": "Arquitecto de Software", "empresa": "Microsoft", "año": "2023"},
    {"cargo": "Docente Universitario", "empresa": "Universidad Distrital", "año": "2023"},
    {"cargo": "Freelancer", "empresa": "Proyectos Independientes", "año": "2023"},
    {"cargo": "Backend Developer", "empresa": "Mercado Libre", "año": "2024"},
    {"cargo": "Frontend Developer", "empresa": "Endava", "año": "2024"},
    {"cargo": "DevOps Engineer", "empresa": "AWS", "año": "2024"},
  ];