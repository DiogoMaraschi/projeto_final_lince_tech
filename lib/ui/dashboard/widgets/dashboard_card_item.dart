import 'package:flutter/material.dart';

class DashboardCardItem extends StatelessWidget {
  const DashboardCardItem({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Card(
        margin: EdgeInsetsGeometry.all(0),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: .start,
            mainAxisAlignment: .spaceAround,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 20, fontWeight: .w700),
                overflow: TextOverflow.ellipsis,
              ),
              Text(subtitle, style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}
