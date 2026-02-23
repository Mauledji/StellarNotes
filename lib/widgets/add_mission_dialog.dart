import 'package:flutter/material.dart';

import '../js/js_bridge.dart';

class AddMissionDialog extends StatefulWidget {
  final Function(String) onAdd;

  const AddMissionDialog({super.key, required this.onAdd});

  @override
  State<AddMissionDialog> createState() => _AddMissionDialogState();
}

class _AddMissionDialogState extends State<AddMissionDialog> {
  final _controller = TextEditingController();
  String _errorMessage = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Llama JS validateMission() antes de guardar
  void _handleSubmit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    final String error = validateMission(text);
    if (error.isNotEmpty) {
      setState(() => _errorMessage = error);
      return;
    }

    widget.onAdd(text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: const Color(0xFFFF6B00).withValues(alpha: 0.5)),
      ),
      title: const Text(
        'NUEVA MISIÓN',
        style: TextStyle(
          color: Color(0xFFFF6B00),
          letterSpacing: 3,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            maxLines: 3,
            style: const TextStyle(color: Colors.white),
            onChanged: (_) {
              if (_errorMessage.isNotEmpty) {
                setState(() => _errorMessage = '');
              }
            },
            decoration: InputDecoration(
              hintText: 'Describe la misión (mín. 10 caracteres)...',
              hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _errorMessage.isNotEmpty
                      ? Colors.redAccent
                      : const Color(0xFFFF6B00).withValues(alpha: 0.3),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _errorMessage.isNotEmpty
                      ? Colors.redAccent
                      : const Color(0xFFFF6B00),
                ),
              ),
            ),
          ),
          if (_errorMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.warning_amber,
                  color: Colors.redAccent,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  _errorMessage,
                  style: const TextStyle(color: Colors.redAccent, fontSize: 12),
                ),
              ],
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'CANCELAR',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.4)),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B00),
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: _handleSubmit,
          child: const Text(
            'LANZAR',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
