import 'package:cupertino_native/cupertino_native.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/nav_tab.dart';
import '../pages/tab_page.dart';
import '../widgets/fallback_tab_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.tabs});

  final List<NavTab> tabs;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.tabs.length, vsync: this);
    _tabController.addListener(_syncTabIndex);
  }

  void _syncTabIndex() {
    if (_tabController.index != _currentIndex) {
      setState(() => _currentIndex = _tabController.index);
    }
  }

  void _onTabSelected(int index) {
    setState(() => _currentIndex = index);
    _tabController.animateTo(index);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// cupertino_native only ships iOS/macOS implementations; everywhere else
  /// (Android, web, desktop) we render the Flutter fallback bar.
  bool get _useNativeTabBar =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  Widget _buildTabBar() {
    if (_useNativeTabBar) {
      return CNTabBar(
        items: [
          for (final tab in widget.tabs)
            CNTabBarItem(
              label: tab.label,
              icon: CNSymbol(tab.iconName),
            ),
        ],
        currentIndex: _currentIndex,
        tint: CupertinoColors.destructiveRed,
        height: 85,
        onTap: _onTabSelected,
      );
    }
    return FallbackTabBar(
      tabs: widget.tabs,
      currentIndex: _currentIndex,
      onTap: _onTabSelected,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Stack(
        children: [
          Positioned.fill(
            child: TabBarView(
              controller: _tabController,
              children: [
                for (final tab in widget.tabs) TabPage(label: tab.label),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildTabBar(),
          ),
        ],
      ),
    );
  }
}
