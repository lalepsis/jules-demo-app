import 'package:flutter/material.dart';
import 'package:jules_demo_app/app/view_models/main_menu_view_model.dart';
import 'package:jules_demo_app/app/views/home_view.dart';
import 'package:jules_demo_app/app/views/settings_view.dart';

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key});

  @override
  _MainMenuViewState createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  final _mainMenuViewModel = MainMenuViewModel();

  final _views = [
    const HomeView(),
    const SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          // Landscape layout
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _mainMenuViewModel.selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _mainMenuViewModel.setSelectedIndex(index);
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.settings),
                      label: Text('Settings'),
                    ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(
                  child: IndexedStack(
                    index: _mainMenuViewModel.selectedIndex,
                    children: _views,
                  ),
                ),
              ],
            ),
          );
        } else {
          // Portrait layout
          return Scaffold(
            body: IndexedStack(
              index: _mainMenuViewModel.selectedIndex,
              children: _views,
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _mainMenuViewModel.selectedIndex,
              onTap: (index) {
                setState(() {
                  _mainMenuViewModel.setSelectedIndex(index);
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
