import 'package:flutter/material.dart';
import 'package:settings_app/class_preferece_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModeScreen extends StatefulWidget {
  const SettingsModeScreen({super.key});

  @override
  State<SettingsModeScreen> createState() => _SettingsModeScreenState();
}

class _SettingsModeScreenState extends State<SettingsModeScreen> {
  bool _isDark = false;
  double _fontSize = 16;
  String _lenguaje = "es";


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadPreferences();
  }

  _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isDark = prefs.getBool(ClassPrefereceKeys.darkmode) ?? false;
      _fontSize = prefs.getDouble(ClassPrefereceKeys.fontSize) ?? 16;
      _lenguaje = prefs.getString(ClassPrefereceKeys.lenguaje) ?? "es";
    });
  }

  _savePreferences(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();

    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Column(
        children: [
          SwitchListTile(
            title: Text("Dark Mode"),
            value: _isDark,
            onChanged: (isDark) {
              setState(() {
                _isDark = isDark;
                _savePreferences(ClassPrefereceKeys.darkmode, isDark);
              });
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: DropdownButtonFormField(
              value: _lenguaje,
              items: [
                DropdownMenuItem(value: "es", child: Text("Español")),
                DropdownMenuItem(value: "en", child: Text("English")),
                DropdownMenuItem(value: "ch", child: Text("Chino")),
              ],
              onChanged: (String? lenguaje) {
                if (lenguaje != null) {
                  setState(() {
                    _lenguaje = lenguaje;
                    _savePreferences(ClassPrefereceKeys.lenguaje, lenguaje);
                  });
                }
              },
            ),
          ),
          Text("Tamaño de la fuente ${_fontSize.toStringAsFixed(0)}"),
          Slider(
            value: _fontSize,
            onChanged: (fontSize) {
              setState(() {
                _fontSize = fontSize;
                _savePreferences(ClassPrefereceKeys.fontSize, fontSize);
              });
            },
            max: 24,
            min: 14,
          ),
        ],
      ),
    );
  }
}
