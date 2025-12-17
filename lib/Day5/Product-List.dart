import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:newproject/Day5/Prodcut-Edit.dart';
import '../firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'Product-View.dart';
import 'Prodcut-Edit.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final FirebaseFirestore fs = FirebaseFirestore.instance;
  late List<Map<String, dynamic>> productList = [];

  Future<void>readProduct() async{
    final List<Map<String, dynamic>> list = [];
    final snapshot = await fs.collection("product").get();
    for(var doc in snapshot.docs){
      list.add(doc.data());
    }
    setState(() {
      productList=list;
    });
  }

  Future<void> reduceProduct(String id) async{
      await fs.collection("product").doc(id).delete();
    await readProduct();
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readProduct();
  }
  @override
  Widget build(BuildContext context) {
    /// 임의의 리스트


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

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue[300],
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            label: '목록',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: '등록',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: '마이페이지',
          ),
        ],
      ),

      body: StreamBuilder(
        stream: fs.collection("product").snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return CircularProgressIndicator(); // 로딩 상태 표시
          }
          return ListView(
              children: snap.data!.docs.map((doc) {
                return GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>productview(id:doc.id)));
                  },
                  child: Card(
                    margin: EdgeInsets.all(6),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  doc['pName'],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.edit_outlined),
                                onPressed: () async{
                                  bool flg= await
                                  Navigator.push(context, MaterialPageRoute(builder: (_)=>EditProduct(id:doc.id)));
                                  if(flg){
                                    readProduct();
                                  }
                                },
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  showDialog(context: context, builder: (context) {
                                    return AlertDialog(
                                      title: Text("삭제"),
                                      content: Text("정말삭제 하실거?"),
                                      actions: [
                                        TextButton(onPressed: (){
                                          reduceProduct(doc.id);
                                          Navigator.of(context).pop();
                                          ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text("삭제되었습니다."),
                                                action: SnackBarAction(
                                                    label: "닫기",
                                                    onPressed: (){},
                                                ),
                                                duration: Duration(seconds: 3),
                                              )
                                          );
                                        }, child: Text("삭제")
                                        ),
                                        TextButton(
                                            onPressed: (){
                                              Navigator.of(context).pop();
                                            },
                                            child: Text("취소")
                                        )
                                      ],
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.category_outlined, size: 18),
                              SizedBox(width: 6),
                              Text(
                                doc['category'],
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.payments_outlined, size: 18),
                              SizedBox(width: 6),
                              Text(
                                '₩ ${doc['price']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            doc['info'],
                            style: TextStyle(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList()
          );
        }
      ),
    );
  }
}