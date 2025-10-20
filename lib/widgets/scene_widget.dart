import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class SceneWidget extends StatefulWidget {
  const SceneWidget({super.key, required this.icon, required this.label, required this.index});
  final String icon;
  final String label;
  final int index;

  @override
  State<SceneWidget> createState() => _SceneWidgetState();
}

class _SceneWidgetState extends State<SceneWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: AppMedia.width(context) * 0.02
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppMedia.width(context) * 0.02
      ),
      height: AppMedia.height(context) * 0.05,
      width: AppMedia.width(context) * 0.45,
      decoration: BoxDecoration(
          color:widget.index%2==0? whiteColor: purpleColor,
          borderRadius: BorderRadius.circular(50)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Icon
          SvgPicture.asset(widget.icon, height: 25, color: widget.index%2==0? blackColor: whiteColor,),
          // Label
          Text(widget.label, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: widget.index%2==0? blackColor: whiteColor),)

        ],
      ),
    );
  }
}
