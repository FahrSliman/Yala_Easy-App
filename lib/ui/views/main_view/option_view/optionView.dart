import 'package:flutter/material.dart';

class OptioView extends StatefulWidget {
  const OptioView({super.key});

  @override
  State<OptioView> createState() => _OptioViewState();
}

class _OptioViewState extends State<OptioView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Text("option"),
      ),
    );
  }
}