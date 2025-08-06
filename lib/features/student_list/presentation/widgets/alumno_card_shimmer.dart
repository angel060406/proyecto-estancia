import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AlumnoCardShimmer extends StatelessWidget {
  const AlumnoCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: ListTile(
          leading: const CircleAvatar(
            backgroundColor: Colors.white,
          ),
          title: Container(
            height: 16,
            width: 200,
            color: Colors.white,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Container(
                height: 12,
                width: 150,
                color: Colors.white,
              ),
              const SizedBox(height: 4),
              Container(
                height: 12,
                width: 120,
                color: Colors.white,
              ),
            ],
          ),
          isThreeLine: true,
        ),
      ),
    );
  }
}