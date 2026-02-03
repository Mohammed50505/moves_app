import 'package:flutter/material.dart';
import 'package:moves_app/view_model.dart';

class CategoryCapsule extends StatelessWidget {
  const CategoryCapsule({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: vm.isDarkMode.value
            ? Colors.grey.shade600.withOpacity(0.6)
            : const Color.fromARGB(255, 238, 235, 235),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text("Action"),
    );
  }
}
