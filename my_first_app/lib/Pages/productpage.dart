import 'package:flutter/material.dart';
import 'package:my_first_app/Components/appbar.dart';

class Productpage extends StatefulWidget {
  const Productpage({super.key});
  @override
  State<StatefulWidget> createState() => _ProductPageState();
}

class _ProductPageState extends State<Productpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComponent(name: '', searchstate: true),
      body: Column(children: []),
    );
  }
}
