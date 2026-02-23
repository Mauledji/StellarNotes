import 'dart:convert';

import 'package:flutter/material.dart';

import '../js/js_bridge.dart';
import '../widgets/add_mission_dialog.dart';
import '../widgets/mission_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> _missions = [];

  @override
  void initState() {
    super.initState();
    _loadMissions();
  }

  // llama JS con el brige para obtener las misiones
  void _loadMissions() {
    final String raw = getMissions();
    final List decoded = jsonDecode(raw);
    setState(() {
      _missions = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    });
  }

  // llama a JS para guardar la mision con el id -> timpestamp y luego recarga para mostrar todo
  void _addMission(String text) {
    final String id = DateTime.now().millisecondsSinceEpoch.toString();
    saveMission(id, text);
    _loadMissions();
  }

  // va a llamar a JS para eliminar la mision por el id, ya luego recarga
  void _deleteMission(String id) {
    deleteMission(id);
    _loadMissions();
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddMissionDialog(onAdd: _addMission),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        title: const Row(
          children: [
            Text('★', style: TextStyle(color: Color(0xFFFF6B00), fontSize: 20)),
            SizedBox(width: 10),
            Text(
              'STELLAR NOTES',
              style: TextStyle(
                color: Colors.white,
                letterSpacing: 4,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: const Color(0xFFFF6B00).withValues(alpha: 0.4),
          ),
        ),
      ),
      body: _missions.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🛸', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 16),
                  Text(
                    'NO HAY MISIONES ACTIVAS',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.3),
                      letterSpacing: 3,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: _missions.length,
              itemBuilder: (_, index) {
                final mission = _missions[index];
                return MissionCard(
                  id: mission['id'],
                  text: mission['text'],
                  timestamp: mission['timestamp'],
                  onDelete: () => _deleteMission(mission['id']),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDialog,
        backgroundColor: const Color(0xFFFF6B00),
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add),
        label: const Text(
          'NUEVA MISIÓN',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
    );
  }
}
