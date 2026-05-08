import 'package:flutter/material.dart';

import '../core/color_manager.dart';
import '../core/width_manager.dart';

class CounterControl extends StatefulWidget {
  final int initialValue;
  final Function(int)? onChanged;
  final double iconSize;
  final double numberSize;
  const CounterControl({super.key, this.initialValue = 0, this.onChanged, required this.iconSize, required this.numberSize});

  @override
  CounterControlState createState() => CounterControlState();
}

class CounterControlState extends State<CounterControl> {
   int count = 1;
  int defult = 1;

  @override
  void initState() {
    super.initState();
    count = widget.initialValue;
  }

  void increment() {
    setState(() {
      count++;
    });
    widget.onChanged?.call(count);
  }

  void decrement() {
    if (count > defult) {
      setState(() {
        count--;
      });
      widget.onChanged?.call(count);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: decrement,
          icon: Icon(Icons.remove, size: widget.iconSize),
        ),

        Text('$count', style: TextStyle(fontSize: widget.numberSize,fontWeight: FontWeight.bold)),

        SizedBox(width: WidthManagers.w8),
        InkWell(
          onTap: () {
            increment();
          },
          child: Icon(
            Icons.add_box_rounded,
            color: ColorManager.primary,
            size: widget.iconSize,
          ),
        ),
      ],
    );
  }
}
