import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui/widgets/custom_background.dart';
import 'package:ui/widgets/highest_weather.dart';

class TodaysWeather extends StatelessWidget {
  const TodaysWeather({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(mainChild: SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 35,),
          Container(
            height: 400,
            width: 250,
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/sun.png"))
            ),
          ),
          Text("19'",style: GoogleFonts.poppins(
              fontSize: 64,
              color: Colors.white,
              fontWeight: FontWeight.w700
          ),),
          Text("Precipitation",
            style: GoogleFonts.poppins(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.w400
            ),),
          SizedBox(height: 10,),
          Text("Max: 24' Min: 18'",
            style: GoogleFonts.poppins(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.w400
            ),),
          SizedBox(height:30,),
          Container(
            height: 200,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/house.png"))
            ),
          ),
          SizedBox(height:20,),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            width: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [Color(0xFF3E2D8F), Color(0xFF9D52AC).withOpacity(.7)],
                    begin:Alignment.bottomRight,
                    end: Alignment.bottomLeft)
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Today",
                      style: GoogleFonts.poppins(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w400
                      ),),
                    Text("July 21",
                      style: GoogleFonts.poppins(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w400
                      ),),

                  ],
                ),
                SizedBox(height: 5,),
                Divider(
                  color:Color(0xFFF7C8FD),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HighestWeather(highestWeather: "19'C", time: "15:00", images:"assets/images/sun.png"),
                    HighestWeather(highestWeather: "19'C", time: "15:00", images:"assets/images/sun.png"),
                    HighestWeather(highestWeather: "19'C", time: "15:00", images:"assets/images/sun.png"),
                    HighestWeather(highestWeather: "19'C", time: "15:00", images:"assets/images/sun.png"),
                  ],
                )
              ],
            ),
          ),


        ],
      ),
    )
    );
  }
}
