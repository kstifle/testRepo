import 'dart:async';

import 'package:flutter/material.dart';
import 'package:alarm_clock/theme.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  DateTime _currentTime = DateTime.now();
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    // Update the time every second
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer timer) => _updateTime(),
    );
  }

  void _updateTime() {
    if (!mounted) return; // Check if the widget is still in the tree
    setState(() {
      _currentTime = DateTime.now();
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Cancel the timer to free up resources
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String formattedTime = DateFormat('h:mm').format(_currentTime);
    final String formattedAmPm = DateFormat('a').format(_currentTime);
    final String formattedDay = DateFormat('EEEE').format(_currentTime);
    final String formattedMonthDay = DateFormat('MMMM d').format(_currentTime);

    return MaterialApp(
      theme: primaryTheme,
      home: Scaffold(
        backgroundColor: AppColors.secondaryAccent,
        body: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            formattedDay,
                            style: TextStyle(
                              fontSize: 180,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(text: formattedTime),
                                TextSpan(
                                  text: ' $formattedAmPm',
                                  style: TextStyle(fontSize: 150),
                                ),
                              ],
                            ),
                            style: TextStyle(fontSize: 500),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            formattedMonthDay,
                            style: TextStyle(
                              fontSize: 180,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
