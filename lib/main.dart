import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // ignore: use_super_parameters
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aprende Fácil',
      debugShowCheckedModeBanner: false,
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  // ignore: use_super_parameters
  const PantallaPrincipal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aprende Fácil'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.school, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                'Bienvenido a Aprende Fácil',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Con Aprende Fácil es tu plataforma educativa donde puedes desarrollar habilidades en diferentes áreas.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const Text(
                'Áreas de Estudio',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Icon(Icons.code, size: 40, color: Colors.blue),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Programación',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('Aprende lenguajes de programación'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Icon(Icons.calculate, size: 40, color: Colors.green),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Matemáticas',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('Domina conceptos matemáticos'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Icon(Icons.palette, size: 40, color: Colors.orange),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Diseño',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            Text('Crea diseños profesionales'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
  class AgendaScreen extends StatelessWidget {
  AgendaScreen({super.key});

  final List<Map<String, dynamic>> actividades = [
    {
      'hora': '7:00 a.m.',
      'nombre': 'Ingreso',
      'descripcion': 'Ingreso al ambiente',
      'icono': Icons.login,
      'color': Colors.purple,
    },
    {
      'hora': '8:00 a.m.',
      'nombre': 'Desayuno',
      'descripcion': 'Comida y bebida',
      'icono': Icons.restaurant,
      'color': Colors.blue,
    },
    {
      'hora': '10:00 a.m.',
      'nombre': 'Práctica',
      'descripcion': 'Trabajo en laboratorio',
      'icono': Icons.engineering,
      'color': Colors.orange,
    },
    {
      'hora': '12:00 p.m.',
      'nombre': 'Almuerzo',
      'descripcion': 'Tiempo de descanso',
      'icono': Icons.restaurant,
      'color': Colors.blue,
    },
    {
      'hora': '1:00 p.m.',
      'nombre': 'Ingreso 2 ',
      'descripcion': 'Ingreso al ambiente',
      'icono': Icons.login,
      'color': Colors.green,
    },
    {
      'hora': '3:00 p.m.',
      'nombre': 'Almuerzo',
      'descripcion': 'Tiempo de descanso',
      'icono': Icons.restaurant,
      'color': Colors.orange,
    },
    {
      'hora': '4:00 p.m.',
      'nombre': 'Ingreso 3',
      'descripcion': 'Ingreso al ambiente',
      'icono': Icons.restaurant,
      'color': Colors.green,
    },
    {
      'hora': '6:00 p.m.',
      'nombre': 'Salida',
      'descripcion': 'Fin del dia estudiando',
      'icono': Icons.logout,
      'color': Colors.purple,
    },
    {
      'hora': '6:30 p.m.',
      'nombre': 'Ingreso al trabajo',
      'descripcion': 'INgreso al trabajo',
      'icono': Icons.work,
      'color': Colors.red,
    },
    {
      'hora': '10:00 p.m.',
      'nombre': 'Salida del trabajo',
      'descripcion': 'Salida del trabajo',
      'icono': Icons.work_off,
      'color': Colors.red,
    },
    {
      'hora': '11:00 p.m.',
      'nombre': 'Dormir',
      'descripcion': 'Hora de dormir',
      'icono': Icons.bed,
      'color': Colors.black,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda del Día'),
        backgroundColor: Colors.blue,
        elevation: 5,
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: actividades.length,

        itemBuilder: (context, index) {
          final actividad = actividades[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 4,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),

              leading: CircleAvatar(
                backgroundColor: actividad['color'],
                child: Icon(actividad['icono'], color: Colors.white),
              ),

              title: Text(
                actividad['nombre'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${actividad['hora']}'),
                  Text(actividad['descripcion']),
                ],
              ),

              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
  }
    class NormasScreen extends StatelessWidget {
  NormasScreen({super.key});

  final List<Map<String, dynamic>> normas = [
    {
      'icono': Icons.access_time,
      'titulo': 'Llegar puntualmente',
      'descripcion': 'Ingresar a tiempo a las clases y actividades.',
    },
    {
      'icono': Icons.record_voice_over,
      'titulo': 'Respetar la palabra',
      'descripcion': 'Escuchar con atención a compañeros e instructor.',
    },
    {
      'icono': Icons.computer,
      'titulo': 'Cuidar los equipos',
      'descripcion': 'Usar correctamente los computadores y materiales.',
    },
    {
      'icono': Icons.cleaning_services,
      'titulo': 'Mantener limpio',
      'descripcion': 'Conservar el ambiente ordenado y limpio.',
    },
    {
      'icono': Icons.people,
      'titulo': 'Participar en clase',
      'descripcion': 'Aportar ideas y trabajar en equipo.',
    },
    {
      'icono': Icons.assignment_turned_in,
      'titulo': 'Entregar evidencias',
      'descripcion': 'Presentar actividades y trabajos a tiempo.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Normas del Ambiente'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Normas del ambiente',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Estas normas ayudan a mantener un ambiente de formación respetuoso, organizado y agradable para todos.',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              Column(
                children: normas.map((norma) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 15),

                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      leading: CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Icon(
                          norma['icono'],
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        norma['titulo'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Text(
                        norma['descripcion'],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      'Compromiso del aprendiz',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Me comprometo a respetar las normas del ambiente de formación, participar activamente y mantener una convivencia adecuada con mis compañeros e instructores.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
    }
  class CompraScreen extends StatelessWidget {
  CompraScreen({super.key});

  final List<Map<String, dynamic>> productos = [
    {'nombre': 'Camiseta', 'precio': '\$45.000', 'icono': Icons.checkroom},
    {'nombre': 'Gorra', 'precio': '\$30.000', 'icono': Icons.sports_baseball},
    {'nombre': 'Zapatos', 'precio': '\$120.000', 'icono': Icons.hiking},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen de Compra'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Tienda Fashion Store',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,

              child: Column(
                children: productos.map((producto) {
                  return ListTile(
                    leading: Icon(producto['icono']),
                    title: Text(producto['nombre']),
                    trailing: Text(producto['precio']),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              elevation: 4,

              child: const Padding(
                padding: EdgeInsets.all(16),

                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text('Subtotal'), Text('\$195.000')],
                    ),

                    SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text('Envío'), Text('\$10.000')],
                    ),

                    Divider(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          '\$205.000',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(12),
              ),

              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Icon(Icons.shopping_cart_checkout, color: Colors.red),

                  SizedBox(width: 10),

                  Text(
                    'Compra lista para confirmar',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  }
   
  class SeguridadScreen extends StatelessWidget {
  SeguridadScreen({super.key});

  final List<Map<String, dynamic>> recomendaciones = [
    {
      'icono': Icons.password,
      'titulo': 'Usar contraseñas seguras',
      'descripcion':
          'Crear contraseñas largas con letras, números y símbolos.',
    },
    {
      'icono': Icons.lock,
      'titulo': 'No compartir claves',
      'descripcion':
          'Mantener privadas las contraseñas y datos personales.',
    },
    {
      'icono': Icons.logout,
      'titulo': 'Cerrar sesión',
      'descripcion':
          'Cerrar la cuenta en computadores o equipos públicos.',
    },
    {
      'icono': Icons.link_off,
      'titulo': 'Verificar enlaces',
      'descripcion':
          'No abrir enlaces sospechosos o desconocidos.',
    },
    {
      'icono': Icons.verified_user,
      'titulo': 'Activar doble verificación',
      'descripcion':
          'Usar autenticación en dos pasos para más seguridad.',
    },
    {
      'icono': Icons.download_for_offline,
      'titulo': 'No descargar archivos desconocidos',
      'descripcion':
          'Evitar archivos de sitios inseguros o extraños.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seguridad Digital'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              const Icon(
                Icons.security,
                size: 100,
                color: Colors.red,
              ),

              const SizedBox(height: 20),

              const Text(
                'Recomendaciones de Seguridad Digital',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Protege tu información personal siguiendo estas recomendaciones básicas de seguridad en internet.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 25),

              Column(
                children: recomendaciones.map((recomendacion) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 15),

                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      leading: CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Icon(
                          recomendacion['icono'],
                          color: Colors.white,
                        ),
                      ),

                      title: Text(
                        recomendacion['titulo'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Text(
                        recomendacion['descripcion'],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
  }
  class RankingScreen extends StatelessWidget {
  RankingScreen({super.key});

  final List<Map<String, dynamic>> participantes = [
    {
      'puesto': '1',
      'nombre': 'Laura',
      'puntaje': '95 puntos',
      'mensaje': 'Excelente participación',
      'icono': Icons.emoji_events,
    },
    {
      'puesto': '2',
      'nombre': 'Camilo',
      'puntaje': '90 puntos',
      'mensaje': 'Muy buen trabajo',
      'icono': Icons.workspace_premium,
    },
    {
      'puesto': '3',
      'nombre': 'Sofía',
      'puntaje': '86 puntos',
      'mensaje': 'Buen desempeño',
      'icono': Icons.military_tech,
    },
    {
      'puesto': '4',
      'nombre': 'Andrés',
      'puntaje': '82 puntos',
      'mensaje': 'Buen esfuerzo',
      'icono': Icons.star,
    },
    {
      'puesto': '5',
      'nombre': 'Valentina',
      'puntaje': '80 puntos',
      'mensaje': 'Sigue mejorando',
      'icono': Icons.star_border,
    },
    {
      'puesto': '6',
      'nombre': 'Daniel',
      'puntaje': '78 puntos',
      'mensaje': 'Buen avance',
      'icono': Icons.thumb_up,
    },
    {
      'puesto': '7',
      'nombre': 'Mariana',
      'puntaje': '75 puntos',
      'mensaje': 'Participación constante',
      'icono': Icons.school,
    },
    {
      'puesto': '8',
      'nombre': 'Juan',
      'puntaje': '70 puntos',
      'mensaje': 'Puede mejorar',
      'icono': Icons.person,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ranking Académico'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              const Icon(
                Icons.leaderboard,
                size: 100,
                color: Colors.red,
              ),

              const SizedBox(height: 15),

              const Text(
                'Ranking de Participantes',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Resultados de la actividad académica',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 25),

              Column(
                children: participantes.map((participante) {
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 15),

                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      leading: CircleAvatar(
                        backgroundColor: Colors.red,
                        child: Text(
                          participante['puesto'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      title: Text(
                        participante['nombre'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(participante['puntaje']),
                          Text(participante['mensaje']),
                        ],
                      ),

                      trailing: Icon(
                        participante['icono'],
                        color: Colors.orange,
                        size: 30,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
