import 'package:flutter/material.dart';
import 'package:newproject/Day6/3.Payment.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class productview extends StatefulWidget {
  final String id;
  const productview({super.key,required this.id});

  @override
  State<productview> createState() => _productviewState();
}


class _productviewState extends State<productview> {
  
  final FirebaseFirestore fs = FirebaseFirestore.instance;
  Map<String,dynamic> info = {};
  Future<void>getProduct() async{
    final snapshot = await fs.collection("product").doc(widget.id).get();
    if(snapshot.exists){
      setState(() {
        info=snapshot.data()!;
      });
    }
    print(info);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProduct();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('제품 목록'),
          centerTitle: true,
          elevation: 0,
          actions: [
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () {},
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("제품명 : ${info["pName"]}"),
              SizedBox(height: 30,),
              Text("카테고리 : ${info["category"]}"),
              SizedBox(height: 30,),
              Text("가격 : ${info["price"]}"),
              SizedBox(height: 30,),
              Text("내용 : ${info["info"]}"),
              SizedBox(height: 30,),
              ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>Payment(price: int.tryParse(info["price"].toString()) ,pName:info["pName"])));
              }, child: Text("구매하기"))
            ],
          ),
        )
    );
  }
}
