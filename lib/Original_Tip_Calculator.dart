


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main(){
  runApp(myApp());
}

class myApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Tip calculator",
      home: tipcalculator(),
    );
  }
}

class tipcalculator extends StatefulWidget {
  @override
  State<tipcalculator> createState() => _tipcalculatorState();
}

class _tipcalculatorState extends State<tipcalculator> {
  TextEditingController enterBill = TextEditingController();
  num totalBillAmt = 0;
  num totalTipAmt = 0;
  num totalAmt = 0;
  num totalBillEachPerson = 0;
  int totalTipPercentAmt = 0;
  int number = 1;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xFFF3f3f4),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Expanded(
                  flex: 2,
                  child: titlePart()),
              Expanded(
                  flex: 4,
                  child: SecondCard_Part()),
              Expanded(
                  flex: 2,
                  child: thrid_part()),
              Expanded(
                  flex: 2,
                  child: fourth_part()),
              Expanded(
                  flex: 2,
                  child: fifth_part()),
            ],
          ),
        ),
      ),
    );
  }

  /// Title part function
  Widget titlePart(){
    return  Row(
      mainAxisAlignment:MainAxisAlignment.center,
      children: [
        Image.asset("Assets/Images/black-Waiter (1).png",width: 70, height: 70,),
        Padding(
          padding: const EdgeInsets.only(left: 11),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(TextSpan(
                text: "Mr", style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w800,),
                children: [
                  TextSpan(text: "TIP",style: GoogleFonts.inter(fontSize:35,fontWeight: FontWeight.w900,)),
                ],
              )),
              Text("Calculator",style: GoogleFonts.inter(fontSize: 25,fontWeight: FontWeight.w600,letterSpacing: 1),)
            ],
          ),
        )

      ],
    );
  }

  /// card part and total bill
  Widget SecondCard_Part(){
    return Card(
      child:Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(21)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('Total Bill P/Person',style: GoogleFonts.inter(fontSize: 25,fontWeight: FontWeight.w600,letterSpacing: 1),),
            Text.rich(TextSpan(text: "\$", style:GoogleFonts.inter(fontSize: 30, fontWeight: FontWeight.w800,),
              children: [
                TextSpan(text: "${totalBillEachPerson == 0 ? "000" : totalBillEachPerson.toStringAsFixed(2) }",style:GoogleFonts.inter(fontSize: 75,fontWeight: FontWeight.w900),),
              ],
            )),
            Divider(
              color: Colors.black54,
              thickness: 1.5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(TextSpan(text: "Total bill\n",style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w600,),
                    children:[TextSpan(text: '\$',style:TextStyle(fontSize: 25, fontWeight: FontWeight.w800,color: Color(0xff01c9be))),
                      TextSpan(text: "${totalAmt == 0 ? '000' : totalAmt}",style:TextStyle(fontSize: 40, fontWeight: FontWeight.w800,color: Color(0xff01c9be)),)
                    ]  ),),
                Text.rich(TextSpan(text: "Total tip\n",style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w600,),
                    children:[TextSpan(text: '\$',style:TextStyle(fontSize: 25, fontWeight: FontWeight.w800,color: Color(0xff01c9be))),
                      TextSpan(text: '${totalTipAmt == 0 ? "000" : totalTipAmt}',style:TextStyle(fontSize: 40, fontWeight: FontWeight.w800,color: Color(0xff01c9be)),)
                    ]  ),),
              ],)

          ],
        ),
      ) ,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(21)
      ),
      elevation: 7,  /// this is used for make shadow in cards
    );
  }

  /// card Enter bill part (text filed)
  Widget thrid_part(){
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text.rich(TextSpan(
            text: 'Enter\n',style:GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w900,),
            children: [
              TextSpan(
                text: 'your bill',style:GoogleFonts.inter(fontSize: 21,fontWeight: FontWeight.w500),
              )
            ]

        )),
        Container(
          width: 300,
          decoration:BoxDecoration(
              color:Colors.white,
              borderRadius: BorderRadius.circular(11)
          ),
          child: TextField(
            controller: enterBill , style: TextStyle(fontSize: 25,fontWeight: FontWeight.w600),
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                prefix: Text('\$',style: GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w600),),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(11)
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                )
            ),
          ),
        )
      ],
    );
  }

  ///  choose your bill part (button/ percentage)

  Widget fourth_part(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(TextSpan(
            text: 'Choose\n',style:GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w900,),
            children: [
              TextSpan(
                text: 'your tip',style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w500),
              )
            ]

        )),
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: (){
                    /// operation perform
                    totalTipPercentAmt = 10;
                    getResult();
                  },
                  child: Container(
                    width: 90,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xff01c9be),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child:Text.rich(TextSpan(
                          text: '10',style:GoogleFonts.inter(fontSize: 35, fontWeight: FontWeight.w900,color: Colors.white),
                          children: [
                            TextSpan(
                              text: '%',style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w400),
                            )
                          ]

                      )),),
                  ),
                ),
                SizedBox(width: 10,),
                InkWell(
                  onTap: (){
                    /// operation perform
                    totalTipPercentAmt = 15;
                    getResult();
                  },
                  child: Container(
                    width: 90,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xff01c9be),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child:Text.rich(TextSpan(
                          text: '15',style:GoogleFonts.inter(fontSize: 35, fontWeight: FontWeight.w900,color: Colors.white),
                          children: [
                            TextSpan(
                              text: '%',style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w400),
                            )
                          ]

                      )),),
                  ),
                ),
                SizedBox(width: 10,),
                InkWell(
                  onTap: (){
                    /// operation perform
                   totalTipPercentAmt = 20;
                    getResult();
                  },
                  child: Container(
                    width: 90,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Color(0xff01c9be),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child:Text.rich(TextSpan(
                          text: '20',style:GoogleFonts.inter(fontSize: 35, fontWeight: FontWeight.w900,color: Colors.white),
                          children: [
                            TextSpan(
                              text: '%',style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w400),
                            )
                          ]

                      )),),
                  ),
                ),
                SizedBox(width: 10,),
              ],

            ),
            InkWell(
              onTap: (){
               num EneterBill = int.parse(enterBill.text.toString());
                setState(() {

                });

                /// here operation perform.
              },
              child: Container(
                width: 300,
                height: 70,
                decoration: BoxDecoration(
                  color: Color(0xff01c9be),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Center(
                    child: Text('Custom tip',style:GoogleFonts.inter(fontSize: 30, fontWeight: FontWeight.w700,color: Colors.white,letterSpacing: 2),)),
              ),
            ),
          ],
        )
      ],
    );
  }

  /// split the total bill in each person

  Widget fifth_part(){
    return Row(
      children: [
        Text.rich(TextSpan(
            text: 'Split\n',style:GoogleFonts.inter(fontSize: 25, fontWeight: FontWeight.w900,),
            children: [
              TextSpan(
                text: 'the total',style:GoogleFonts.inter(fontSize: 21, fontWeight: FontWeight.w500),
              )
            ]

        )),
        SizedBox(width: 40,),
        Expanded(
          flex: 2,
          child: InkWell(
            onTap: (){
              /// operation perform.............
              if(number > 1){
                number--;
              }
              getResult();
            },
            child: Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                  color: Color(0xff01c9be),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(11),bottomLeft:Radius.circular(11) )
              ),
              child: Center(
                child: Icon(Icons.remove,size: 50, color: Colors.white,),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            height: 70,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xffffffff),
            ),
            child: Center(child: Text('$number',style:GoogleFonts.inter(fontSize: 30, fontWeight: FontWeight.w900),)),
          ),
        ),
        Expanded(
          flex: 2,
          child: InkWell(
            onTap: (){

              /// operation perform.............
              number++;
              getResult();
            },
            child: Container(
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                color: Color(0xff01c9be),
                borderRadius: BorderRadius.only(topRight: Radius.circular(11),bottomRight:Radius.circular(11) ),
              ),
              child: Center(
                child: Icon(Icons.add,size: 50, color: Colors.white,),
              ),
            ),
          ),
        ),
      ],
    );
  }



  /// Logic part operation build here ( Mathematical operation done here )
 void getResult(){
    if(enterBill.text !="") {
      totalBillAmt = double.parse(enterBill.text.toString());
      totalTipAmt = totalBillAmt * (totalTipPercentAmt / 100);
      totalAmt = totalBillAmt + totalTipAmt;
      totalBillEachPerson = totalAmt / number;
    }else {
      number = 1;

    }
    setState(() {

    });

 }

}





