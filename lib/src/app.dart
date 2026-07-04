import 'package:flutter/cupertino.dart';

import 'models/nav_tab.dart';
import 'screens/home_screen.dart';

const List<NavTab> _tabs = [
  NavTab(label: 'Home', iconName: 'homepod.and.appletv.fill'),
  NavTab(label: 'Videos', iconName: 'video.badge.waveform.fill'),
  NavTab(label: 'Messages', iconName: 'message.badge.waveform.fill'),
  NavTab(label: 'Terminal', iconName: 'apple.terminal.on.rectangle.fill'),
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
