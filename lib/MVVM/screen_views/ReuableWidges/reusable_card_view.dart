import 'package:flutter/material.dart';


class ReusableCardView extends StatelessWidget {
  final String tittle;
  final dynamic value;
  const ReusableCardView({super.key, required this.tittle, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
            padding: EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tittle),
              Text(value.toString()),
            ],
          ),
        ),
        Divider(),
      ],
    );
  }
}
