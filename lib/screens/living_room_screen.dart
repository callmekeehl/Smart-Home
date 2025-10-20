import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smart_home/constants/colors.dart';
import 'package:smart_home/utils/screen_size.dart';

import '../widgets/gadget_card.dart';

class LivingRoomScreen extends StatefulWidget {
  const LivingRoomScreen({super.key});

  @override
  State<LivingRoomScreen> createState() => _LivingRoomScreenState();
}

class _LivingRoomScreenState extends State<LivingRoomScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/images/living_room.png"), fit: BoxFit.cover)
        ),
        child: Stack(
          children: [

            // Appbar and Icons
            Positioned(
                top: AppMedia.height(context) * 0.07,
                left: AppMedia.width(context) * 0.03,
                right: AppMedia.width(context) * 0.03,

                child: SizedBox(
                  height: AppMedia.height(context) * 0.2,
                  width: AppMedia.width(context) * 0.95,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back Button
                      GestureDetector(
                        child: Container(
                          padding: EdgeInsets.all(12),
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: greyColor.withOpacity(0.8),
                          ),
                          child: SvgPicture.asset("assets/icons/back.svg", color: whiteColor,),
                        ),
                        onTap: ()=> Navigator.pop(context),
                      ),
                      // Icons Column
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Notif Icon
                          Container(
                            padding: EdgeInsets.all(10),
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: greyColor.withOpacity(0.8),
                            ),
                            child: SvgPicture.asset("assets/icons/notif.svg", color: whiteColor,),
                          ),
                          // Scab Icon
                          Container(
                            padding: EdgeInsets.all(10),
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: greyColor.withOpacity(0.8),
                            ),
                            child: SvgPicture.asset("assets/icons/scan.svg", color: whiteColor,),
                          ),
                          // Settings Icon
                          Container(
                            padding: EdgeInsets.all(13),
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: greyColor.withOpacity(0.8),
                            ),
                            child: SvgPicture.asset("assets/icons/settings2.svg", color: whiteColor,),
                          )
                        ],
                      ),
                    ],
                  ),
                )
            ),

            // Content Container
            Positioned(
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: AppMedia.width(context) * 0.03
                  ),
                  height: AppMedia.height(context) * 0.7,
                  width: AppMedia.width(context),
                  decoration: BoxDecoration(
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Material(
                        color: Colors.transparent,
                        child: Text("Living room", style: TextStyle(color: whiteColor, fontSize: 50, fontWeight: FontWeight.bold),),
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: AppMedia.height(context) * 0.28,
                            width: AppMedia.width(context) * 0.3,
                            decoration: BoxDecoration(
                                border: Border.all(
                                  color: whiteColor,
                                ),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Icon(Icons.add, color: whiteColor, size: 40,),
                          ),
                          SizedBox(width: AppMedia.width(context) * 0.03,),
                          Expanded(
                            child: GadgetCard(cardColor: purpleColor, darkColor: darkPurple, icon: "assets/icons/tv.svg", objet: "Smart TV", model: "LG C3 OLED",),
                          ),
                        ],
                      ),
                      SizedBox(height: AppMedia.height(context) * 0.01,),
                      // Card ROW
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: GadgetCard(cardColor: glassColor, darkColor: lightColor, icon: "assets/icons/speaker.svg", objet: "Smart Speaker", model: "Xiaomi Mi Smart Speaker",),
                          ),
                          SizedBox(width: AppMedia.width(context) * 0.03,),
                          Flexible(
                            child: GadgetCard(cardColor: glassColor, darkColor: lightColor, icon: "assets/icons/lamp.svg", objet: "Smart Lamp", model: "Smart LED build",),
                          ),

                        ],
                      ),
                      SizedBox(height: 30,),
                    ],
                  ),
                )
            )
          ],
        ),
      ),
    );
  }
}
