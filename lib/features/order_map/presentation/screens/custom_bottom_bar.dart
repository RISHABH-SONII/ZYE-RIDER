/*
import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {
  final Function() onFirstTabPressed;
  final Function() onSecondTabPressed;

  const CustomBottomBar({
    Key? key,
    required this.onFirstTabPressed,
    required this.onSecondTabPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70, // Adjust the height as needed
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onFirstTabPressed,
              child: Container(
                color: Colors.blue,
                child: Center(child: Text('acceptedPage')),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onSecondTabPressed,
              child: Container(
                color: kMainColor,
                child: Center(child: Text('acceptedPage')),
              ),
            ),
          ),
        ],
      ),
    );
  }
} */
