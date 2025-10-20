import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/colors.dart';
import '../utils/screen_size.dart';

class GadgetCard extends StatefulWidget {
  const GadgetCard({super.key, required this.cardColor, required this.darkColor, required this.icon, required this.objet, required this.model});
  final Color cardColor;
  final Color darkColor;
  final String icon;
  final String objet;
  final String model;

  @override
  State<GadgetCard> createState() => _GadgetCardState();
}

class _GadgetCardState extends State<GadgetCard> {
  bool isSwitched = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: AppMedia.width(context) * 0.03,
          vertical: AppMedia.height(context) * 0.04
      ),
      height: AppMedia.height(context) * 0.28,
      width: AppMedia.width(context) * 0.47,
      decoration: BoxDecoration(
          color: isSwitched? widget.cardColor : widget.darkColor,
          borderRadius: BorderRadius.circular(30)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(widget.icon, color: whiteColor,),
              Transform.scale(
                scale: 2,
                child: Transform.rotate(
                  angle: 1.5708,
                  child: Switch(
                    value: isSwitched,
                    onChanged: (bool newValue){
                      setState(() {
                        isSwitched = newValue;
                      });
                    },
                    activeColor: widget.darkColor,
                    thumbIcon: MaterialStateProperty.resolveWith<Icon?>(
                          (Set<MaterialState> states) {
                        if (states.contains(MaterialState.selected)) {
                          return const Icon(Icons.power_settings_new, color: Colors.white); // ON state
                        }
                        return const Icon(Icons.power_settings_new, color: Colors.white,); // OFF state
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.objet, style: TextStyle(color: whiteColor, fontWeight: FontWeight.bold, fontSize: 20),),
              SizedBox(height: AppMedia.height(context) * 0.01,),
              Text(widget.model, style: TextStyle(color: whiteColor.withOpacity(0.6), fontSize: 17),)
            ],
          )
        ],
      ),
    );
  }
}
