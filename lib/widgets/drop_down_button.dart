import 'package:flutter/material.dart';

class MyDropdownButton extends StatefulWidget {
  final List<String> items;
  final String selectedItem;
  final Function(String) onChanged;

  const MyDropdownButton({super.key, 
    required this.items,
    required this.selectedItem,
    required this.onChanged,
  });

  @override
  State<MyDropdownButton> createState() => _MyDropdownButtonState();
}

class _MyDropdownButtonState extends State<MyDropdownButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[200], // Adjust color as needed
      ),
      child: DropdownButton<String>(
        underline: Container(),
        icon: const SizedBox.shrink(),
        dropdownColor: Colors.grey[100], // Adjust color as needed
        value: widget.selectedItem,
        items: widget.items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {
          if (newValue != null) {
            widget.onChanged(newValue);
          }
        },
      ),
    );
  }
}
