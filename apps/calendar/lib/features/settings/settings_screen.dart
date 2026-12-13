import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _use24Hour = false;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(
          title: const Text('24-Hour Time Format'),
          value: _use24Hour,
          onChanged: (v) => setState(() => _use24Hour = v),
        ),
        SwitchListTile(
          title: const Text('Event & Task Notifications'),
          value: _notificationsEnabled,
          onChanged: (v) => setState(() => _notificationsEnabled = v),
        ),
      ],
    );
  }
}
