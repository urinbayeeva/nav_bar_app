import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'models/nav_tab.dart';
import 'screens/home_screen.dart';

const List<NavTab> _tabs = [
  NavTab(
    label: 'Home',
    iconName: 'homepod.and.appletv.fill',
    fallbackIcon: CupertinoIcons.tv_fill,
  ),
  NavTab(
    label: 'Videos',
    iconName: 'video.badge.waveform.fill',
    fallbackIcon: CupertinoIcons.video_camera_solid,
  ),
  NavTab(
    label: 'Messages',
    iconName: 'message.badge.waveform.fill',
    fallbackIcon: CupertinoIcons.chat_bubble_2_fill,
  ),
  NavTab(
    label: 'Terminal',
    iconName: 'apple.terminal.on.rectangle.fill',
    fallbackIcon: Icons.terminal,
  ),
];

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(tabs: _tabs),
    );
  }
}
