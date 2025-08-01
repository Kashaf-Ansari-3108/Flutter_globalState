import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_app/provider/theme_provider.dart';

class SettingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings'), centerTitle: true),
      body: Consumer<ThemeProvider>(
        builder: (_, provider, _) {
          return SwitchListTile.adaptive(
            title: Text('Dark Mode'),
            subtitle: Text('Change Theme Mode here'),
            value: provider.getThemeValue(),
            onChanged: (value) {
              provider.updateTheme(value: value);
            },
          );
        },
      ),
    );
  }
}
