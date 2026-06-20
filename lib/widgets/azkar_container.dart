import 'package:flutter/material.dart';

class AzkarContainerWidget extends StatelessWidget {
  const AzkarContainerWidget({
    super.key,
    required this.zikr,
    required this.onTapLeft,
    required this.onTapRight,
  });
  final String zikr;
  final VoidCallback onTapLeft; // (){}
  final VoidCallback onTapRight;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 70, left: 20, right: 20, bottom: 20),
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blueGrey,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: onTapLeft,
            icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          ),
          SizedBox(
            width: 250,
            child: Text(
              zikr,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),
          IconButton(
            onPressed: onTapRight,
            icon: Icon(Icons.arrow_forward_ios, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
