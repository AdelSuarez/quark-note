import 'package:flutter/material.dart';
import 'package:quark_note/core/const/destinations.dart';
import 'package:quark_note/presentation/widgets/widgets.dart';

class RootScreen extends StatefulWidget {
  static const String routeName = "root_screen";
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _selectedIndex = 0;

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: Destinations.values.map((page) => page.screen).toList(),
      ),
      bottomNavigationBar: BottomNav(
        index: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
      ),
    );
  }
}
