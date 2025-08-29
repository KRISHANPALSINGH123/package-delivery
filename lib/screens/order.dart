import 'package:flutter/material.dart';

class order extends StatefulWidget {
  const order({super.key});

  @override
  State<order> createState() => _orderState();
}

class _orderState extends State<order> {
  bool current=true, past=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Container(
        margin: EdgeInsets.only(top: 30),
        child: Column(
          children: [
            Center(
                child: Text(
              "order page",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            )),
            Expanded(
              child: Container(
                  padding: EdgeInsets.only(left: 20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30))),
                  width: MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        SizedBox(
                          height: 40,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            current?Material(
                              elevation:3.0,
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black45, width: 2),borderRadius: BorderRadius.circular(20)),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      "image/currentorder.png",
                                      height: 150,
                                      width: 150,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(
                                      "Curent\nOrder",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          fontSize: 28),
                                    )
                                  ],
                                ),
                              ),
                            ):
                            GestureDetector(
                              onTap:(){
                                current=true;
                                past=false;
                                setState(() {

                                });
                              },
                              child: Container(
                                                    padding: EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: Colors.black45, width: 2),borderRadius: BorderRadius.circular(20)),
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                    "image/currentorder.png",
                                                    height: 130,
                                                    width: 130,
                                                    fit: BoxFit.cover,
                                                  ),SizedBox(height: 10,),
                                                  Text(
                                                    "Currrent\nOrder",
                                                    style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.black,
                                                        fontSize: 24),
                                                  )
                                                ],
                                              ),
                                            ),
                            ),
                            past?Material(
                              elevation:3.0,
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black45, width: 2),borderRadius: BorderRadius.circular(20)),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      "image/delivery-man.png",
                                      height: 150,
                                      width: 150,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(
                                      "Past\nOrder",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          fontSize: 28),
                                    )
                                  ],
                                ),
                              ),
                            ):
                            GestureDetector(
                              onTap: (){
                                current=false;
                                past=true;
                                setState(() {

                                });
                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black45, width: 2),borderRadius: BorderRadius.circular(20)),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      "image/delivery-man.png",
                                      height: 130,
                                      width: 130,
                                      fit: BoxFit.cover,
                                    ),SizedBox(height: 10,),
                                    Text(
                                      "Past\nOrder",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          fontSize: 24),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),SizedBox(height: 30,),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              child: Column(children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                  Icon(Icons.location_on,size: 30,color: Colors.blue,),
                                  Text("Manin Market",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),)
                                ],),
                                Row(children: [Image.asset("image/parcel.png",height: 130,width: 130,fit: BoxFit.cover,)],)
                              ],
                              ),
                            )

                      ]))),
            )
          ],
        ),
      ),
    );
  }
}
