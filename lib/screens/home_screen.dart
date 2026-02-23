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
  Map<String, dynamic> _browserInfo = {};

  @override
  void initState() {
    super.initState();
    _loadMissions();
    _loadBrowserInfo();
  }

  // Llama JS para obtener las misiones del localStorage
  void _loadMissions() {
    final String raw = getMissions();
    final List decoded = jsonDecode(raw);
    setState(() {
      _missions = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    });
  }

  // Llama JS para leer info del navegador via getBrowserInfo()
  void _loadBrowserInfo() {
    final String raw = getBrowserInfo();
    setState(() {
      _browserInfo = Map<String, dynamic>.from(jsonDecode(raw));
    });
  }

  // Llama JS para guardar la mision
  void _addMission(String text) {
    final String id = DateTime.now().millisecondsSinceEpoch.toString();
    saveMission(id, text);
    _loadMissions();
  }

  // Llama JS window.confirm() nativo antes de eliminar
  void _deleteMission(String id, String text) {
    final bool confirmed = confirmDelete(text);
    if (confirmed) {
      deleteMission(id);
      _loadMissions();
    }
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) => AddMissionDialog(onAdd: _addMission),
    );
  }

  Widget _buildMissionControlBanner() {
    if (_browserInfo.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: const Color(0xFF111111),
      child: Row(
        children: [
          const Icon(Icons.travel_explore, color: Color(0xFFFF6B00), size: 14),
          const SizedBox(width: 8),
          Text(
            '${_browserInfo['browser']}  ·  ${_browserInfo['language']}  ·  ${_browserInfo['screen']}',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.55),
              fontSize: 12,
              letterSpacing: 1.5,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFFFF6B00).withValues(alpha: 0.4),
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'JS INTEROP',
              style: TextStyle(
                color: Color(0xFFFF6B00),
                fontSize: 10,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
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
      body: Column(
        children: [
          _buildMissionControlBanner(),
          Container(height: 1, color: const Color(0xFF2A2A2A)),
          Expanded(
            child: _missions.isEmpty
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
                        onDelete: () =>
                            _deleteMission(mission['id'], mission['text']),
                      );
                    },
                  ),
          ),
        ],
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
