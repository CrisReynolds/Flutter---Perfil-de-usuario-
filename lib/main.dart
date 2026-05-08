import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: PerfilScreen(),
));

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  // Datos del usuario — en una app real vendrían de una API
  static const nombreUsuario = 'María García';
  static const ocupacion = 'Desarrolladora Flutter';
  static const ciudad = 'Santa Cruz, Bolivia';
  static const seguidores = '1.2K';
  static const siguiendo = '340';
  static const proyectos = '27';
  static const habilidades = ['Flutter', 'Dart', 'Firebase', 'REST API', 'Git'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ─── HEADER CON FONDO DE COLOR ───
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7B68EE), Color(0xFF4CC9F0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  children: [
                    // Avatar con borde blanco
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const CircleAvatar(
                        radius: 50,
                        backgroundColor: Color(0xFF16213E),
                        child: Icon(Icons.person, size: 56, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      nombreUsuario,
                      style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      ocupacion,
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.location_on, size: 14, color: Colors.white70),
                        SizedBox(width: 4),
                        Text(ciudad, style: TextStyle(fontSize: 12, color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),

              // ─── ESTADÍSTICAS ───
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    _buildStat(seguidores, 'Seguidores'),
                    _buildDivider(),
                    _buildStat(siguiendo, 'Siguiendo'),
                    _buildDivider(),
                    _buildStat(proyectos, 'Proyectos'),
                  ],
                ),
              ),

              // ─── HABILIDADES ───
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  color: const Color(0xFF16213E),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Habilidades',
                          style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8, runSpacing: 8,
                          children: habilidades.map((h) => Chip(
                            label: Text(h, style: const TextStyle(color: Colors.white, fontSize: 12)),
                            backgroundColor: const Color(0xFF7B68EE),
                            padding: EdgeInsets.zero,
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget auxiliar para cada estadística
  Widget _buildStat(String valor, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(valor, style: const TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF7878A0))),
        ],
      ),
    );
  }

  Widget _buildDivider() => Container(width: 1, height: 40, color: const Color(0xFF2A2A45));
}