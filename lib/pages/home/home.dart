import 'dart:io';

import 'package:flutter/material.dart';
import 'package:networkanalyzer/constants/constants.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? results;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  Future<String?> getHostName(String ip) async {
    try {
      final result = await InternetAddress.lookup(ip);
      if (result.isNotEmpty) {
        return result.toString(); // Returns the hostname (if any)
      }
    } catch (e) {
      Constants.logger.f("Reverse DNS lookup failed for $ip: $e");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Frazile Network Analyzer',
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            MaterialButton(
              onPressed: () async {
                results = await getHostName('192.168.1.4');
                Constants.logger.w(results);
              },
              color: Colors.pink,
              textColor: Colors.white,
              child: Text('Get Active Connections!'),
            ),
          ],
        ),
      ),
    );
  }
}
