//import 'dart:ffi';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petkuraapp/components/dimensions.dart';
import 'package:petkuraapp/widgets/big_text.dart';
import 'package:petkuraapp/widgets/icon_and_text_widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../widgets/small_text.dart';
import 'colors.dart';

class VetPageBody extends StatefulWidget {
  const VetPageBody({super.key});

  @override
  _VetPageBodyState createState() => _VetPageBodyState();
}

class _VetPageBodyState extends State<VetPageBody> {
  PageController pageController = PageController(viewportFraction: 0.85);
  var _currPageValue=0.0;
  double _scaleFactor=0.8;
  double _height = Dimensions.pageViewContainer;
  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      setState(() {
        _currPageValue= pageController.page!;
      });
    });
  }
  @override
  void dispose(){
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          //color: const Color(0xFF19D2C1),
          height:  Dimensions.pageView,
          child: PageView.builder(
              controller: pageController,
              itemCount: 5,
              itemBuilder: (context, position){
                return _buildPageItem(position);
              }),
        ),
        new DotsIndicator(
          dotsCount: 5,
          position: _currPageValue,
          decorator: DotsDecorator(
            activeColor: AppColors.mainColor,
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radios30)),
          ),
        ),
        // Popular text
        SizedBox(height: Dimensions.height15,),
        Container(
          margin: EdgeInsets.only(left: Dimensions.width30),
          child: Row(
            //crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              BigText(text: "Popular ",),
              Container(
                margin: const EdgeInsets.only(bottom: 2),
                child: BigText(text: ".", color: Colors.black26),
              ),
              SizedBox(width: Dimensions.width10,),
              Container(
                margin: const EdgeInsets.only(bottom: 2),
                child: SmallText(text: "Veterinary clinics",),
              ),
              //list of vet and imagen

            ],

          ),
        ),
        Container(
          height: 900,
          child: ListView.builder(
              physics: NeverScrollableScrollPhysics(), // El scroll lo maneja el SingleChildScrollView de MainPetkura
              //physics: AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 10,
              itemBuilder:(context, index){
                return Container(
                  margin: EdgeInsets.only(left: Dimensions.width20,right: Dimensions.width20,bottom: Dimensions.height10),
                  child: Row(
                    children: [
                      Container(
                        width:120,
                        height:120,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(Dimensions.radios20),
                            color: Colors.white38,
                            image: DecorationImage(
                                image: AssetImage(
                                    "assets/image/Clinica-Fauna.webp"
                                ))
                        ),
                      )
                    ],
                  ),
                );
              }),
        ),
      ],
    );
  }
  Widget _buildPageItem(int index){
    Matrix4 matrix = new Matrix4.identity();
    if(index==_currPageValue.floor()){
      var currScale = 1-(_currPageValue-index)*(1-_scaleFactor);
      var currTrans = _height*(1-currScale)/2;
      matrix = Matrix4.diagonal3Values(1, currScale, 1)..setTranslationRaw(0, currTrans, 0);

    }else if ( index==_currPageValue.floor()+1){
      var currScale = _scaleFactor+(_currPageValue-index+1)*(1-_scaleFactor);
      var currTrans = _height*(1-currScale)/2;
      matrix = Matrix4.diagonal3Values(1, currScale, 1);
      matrix = Matrix4.diagonal3Values(1, currScale, 1)..setTranslationRaw(0, currTrans, 0);

    }else if ( index==_currPageValue.floor()-1){
      var currScale = 1-(_currPageValue-index)*(1-_scaleFactor);
      var currTrans = _height*(1-currScale)/2;
      matrix = Matrix4.diagonal3Values(1, currScale, 1);
      matrix = Matrix4.diagonal3Values(1, currScale, 1)..setTranslationRaw(0, currTrans, 0);

    }else{
      var currScale=0.8;
      matrix = Matrix4.diagonal3Values(1, currScale, 1)..setTranslationRaw(0, _height*(1-_scaleFactor)/2, 0);
    }

    return Transform(
        transform: matrix,
        child: Stack(
          children: [
            Container(
              height: Dimensions.pageViewContainer,
              margin: EdgeInsets.only(top:7,left:9, right: 9),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radios30),
                  color: index.isEven?Color(0xFF69c5df):Color(0xFF9294cc),
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image:AssetImage(
                          "assets/image/Veterinaria-Jardines.webp"
                      ))
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: Dimensions.pageViewTextContainer,
                margin: EdgeInsets.only(left:Dimensions.height20, right:Dimensions.height20,bottom:Dimensions.width20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radios20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Color(0xFFe8e8e8),
                          blurRadius: 7.0,
                          offset: Offset(6,7)
                      ),
                      BoxShadow(
                          color:  Colors.white,
                          offset: Offset(-5,0)
                      ),
                      BoxShadow(
                          color:  Colors.white,
                          offset: Offset(5,0)
                      )
                    ]

                ),
                child:  Container(
                  padding: EdgeInsets.only(top:Dimensions.height15, left:Dimensions.height10, right: Dimensions.height10),
                  child: Column(
                    children: [
                      BigText(text: "Veterinaria Jardines Celaya"),
                      SizedBox(height: Dimensions.height10,),
                      Row(
                        children: [
                          /*Wrap(
                            children: List.generate(5,(index)=> Icon(Icons.star,color: AppColors.mainColor, size: 18,)),
                          ),*/
                          // Reemplaza tu Wrap por esto:
                          RatingBarIndicator(
                            rating: 4.7, // <--- Aquí pones tu calificación exacta
                            itemBuilder: (context, index) => Icon(
                              Icons.star,
                              color: AppColors.secondColor, // Tu color aqua de PetKura
                            ),
                            itemCount: 5,
                            itemSize: Dimensions.iconSize20,
                            direction: Axis.horizontal,
                            // Esta es la magia: permite el llenado fraccionado perfecto
                            unratedColor: AppColors.textColor.withOpacity(0.3), // Color para la parte vacía
                          ),
                          SizedBox(width: 10,),
                          SmallText(text:"4.7",size: 13,),
                          SizedBox(width: 15,),
                          SmallText(text:"255",size: 13,),
                          SizedBox(width: 12,),
                          SmallText(text:" Comments",size: 13,),
                        ],
                      ),
                      SizedBox(height: Dimensions.height20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconAndTextWidgets(
                            icon: Icons.call, // <--- Este es el icono de teléfono
                            text: "461 219 7069  ",
                            iconColor: AppColors.iconColorRed,),
                          IconAndTextWidgets(
                            icon: Icons.location_on, // <--- Este es el icono de teléfono
                            text: "38078  ",
                            iconColor: AppColors.yellowColor,),
                          IconAndTextWidgets(
                            icon: Icons.schedule, // <--- Este es el icono de teléfono
                            text: "10:00a.m.-7:00p.m.",
                            iconColor: AppColors.iconColor2,)
                        ],
                      )
                    ],
                  ),
                ),

              ),
            )
          ],)

    );
  }
}


