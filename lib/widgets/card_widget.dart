import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.icon, required this.label, required this.date, required this.time, required this.colorList});
  final String icon;
  final String label;
  final String date;
  final String time;
  final List<Color> colorList ;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      padding: EdgeInsets.all(15),
      height: AppMedia.height(context) * 0.25,
      width: AppMedia.width(context) * 0.7,
      decoration: BoxDecoration(
          color: lightColor,
          borderRadius: BorderRadius.circular(30)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon
              Container(
                padding: EdgeInsets.all(5),
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                    color: whiteColor,
                    gradient: LinearGradient(
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                        colors: colorList
                    ),
                    shape: BoxShape.circle
                ),
                child: SvgPicture.asset(icon),
              ),
              SvgPicture.asset("assets/icons/settings1.svg", color: whiteColor,)
            ],
          ),
          Text(label, style: TextStyle(color: whiteColor, fontSize: 20, fontWeight: FontWeight.bold),),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(date, style: TextStyle(color: whiteColor, fontSize: 17),),
              Text(time, style: TextStyle(color: whiteColor, fontSize: 17),)

            ],
          )
        ],
      ),
    );
  }
}
