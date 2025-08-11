
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget{
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController totalBill = TextEditingController();



  num TotalBill = 000;
  int addNumber = 1;
  num totalTipEachPerson = 0;
  num totalTip = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 60),
        width:  double.infinity,
        height:  double.infinity,
        color: Colors.grey.shade300,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("Assets/Images/black-Waiter (1).png",width: 105,height: 110,),
                Column(
                  children: [
                    Text("TIP",style:TextStyle(fontSize: 50, fontWeight: FontWeight.bold),),
                    Text("Calculator",style:TextStyle(fontSize: 25, fontWeight: FontWeight.bold,letterSpacing: 2)),
                  ],
                )
              ],
            ),
            Container(
              padding: EdgeInsets.only(top: 20),
              margin  : EdgeInsets.symmetric(horizontal: 20),
              width: double.infinity,
              height: 280,
              decoration: BoxDecoration(
                color: Colors.white,
                // border: BoxBorder.all(width: 4,color: Colors.grey.shade400),
                boxShadow: [BoxShadow(color: Colors.black54,blurRadius:5.0),],
                borderRadius: BorderRadius.circular(21),
              ),
              child: Column(
                children: [
                  Text('Total Bill p/person',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                  Text('\$${totalTipEachPerson.toStringAsFixed(2)}',style: TextStyle(fontSize: 50,fontWeight: FontWeight.bold)),
                  Container(
                   margin: EdgeInsets.symmetric(horizontal: 25),
                    width: double.infinity,
                    height: 2.5,
                    color: Colors.black,
                  ),
                  SizedBox(height: 30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text('Total bill',style: TextStyle(fontSize: 25,),),
                          Text('\$${TotalBill}',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Color(0xff01c8bd)),),
                        ],
                      ),
                      Column(
                        children: [
                          Text('Total tip',style: TextStyle(fontSize: 25, ),),
                          Text('\$${totalTip}',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Color(0xff01c8bd))),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('Enter', style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),
                    Text('your bill', style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),)
                  ],
                ),
                Container(
                  width: 270,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: TextField(
                    controller: totalBill, style: TextStyle(fontSize: 28,fontWeight: FontWeight.w600),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hint: Text("\$",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(5)
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(5)
                      ),
                    ),
                  ),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('Choose', style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),
                    Text('your tip', style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),)
                  ],
                ),
                Row(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: (){
                        /// operation perform here
                        int yourTip = 10;
                        num totalTips = yourTip / TotalBill * 100;
                        TotalBill = totalTips;

                      },
                      child: Container(
                        width: 85,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Color(0xff01c8bd),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(child: Text('10%',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800,color: Colors.white),)),
                      ),
                    ),
                    SizedBox(width: 8,),
                    InkWell(
                      onTap: (){
                        /// operation perform here
                        print('select 15% ');
                      },
                      child: Container(
                        width: 85,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Color(0xff01c8bd),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(child: Text('15%',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800,color: Colors.white),)),
                      ),
                    ),
                    SizedBox(width: 8,),
                    InkWell(
                      onTap: (){
                        /// operation perform here
                        print('select 20% ');
                      },
                      child: Container(
                        width: 85,
                        height: 70,
                        decoration: BoxDecoration(
                          color: Color(0xff01c8bd),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(child: Text('20%',style: TextStyle(fontSize: 30,fontWeight: FontWeight.w800,color: Colors.white),)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            InkWell(
              onTap: (){
                /// total bill display
                num enteredBill = num.parse(totalBill.text.toString());

                /// to know total bill and display
                num calculateTip = enteredBill;
                TotalBill = calculateTip;

                /// split total in each person
                num eachPerson = TotalBill/addNumber;
                totalTipEachPerson = eachPerson;

                setState(() {

                });
                /// operation perform here

                print('calculate total value');
                },
              child: Container(
                margin: EdgeInsets.only(left: 135),
                width: 270,
                height: 70,
                decoration: BoxDecoration(
                  color: Color(0xff01c8bd),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Center(child: Text("Custom tip",style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600,color: Colors.white,letterSpacing: 2.5),)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
              Column(
                children: [
                  Text('Split', style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),
                  Text('the total', style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),)
                ],
              ),
              Row(
                children: [
                  InkWell(
                    onTap: (){
                      if(addNumber > 1){
                        addNumber--;
                      }
                      setState(() {

                      });
                      /// operation perform
                    },
                    child: Container(
                      width:85,
                      height: 70,
                      decoration: BoxDecoration(
                        color:Color(0xff01c8bd),
                        borderRadius: BorderRadius.only(topLeft:Radius.circular(11),bottomLeft:Radius.circular(11) ),
                      ),
                      child: Icon(Icons.remove,size: 50,color: Colors.white,),
                    ),
                  ),
                  Container(
                      width:105,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white
                      ),
                      child: Center(child: Text("$addNumber", style: TextStyle(fontWeight: FontWeight.w600,fontSize: 32),)),
                    ),
                  InkWell(
                    onTap: (){
                      /// operation perform
                      addNumber++;
                      setState(() {

                      });
                    },
                    child: Container(
                      width:85,
                      height: 70,
                      decoration: BoxDecoration(
                        color:Color(0xff01c8bd),
                        borderRadius: BorderRadius.only(topRight: Radius.circular(11),bottomRight: Radius.circular(11)),
                      ),
                      child: Icon(Icons.add,size: 50,color: Colors.white,),
                    ),
                  ),
                ],
              ),
            ],),
          ],
        ),
      ),
    );
  }
}