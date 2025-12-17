import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final FirebaseFirestore fs = FirebaseFirestore.instance;
    // fs객체를 통해 collection 접근
    // users컬렉션에 접근하고 싶으면 fs.collection("users");
    // users컬렉션 삽입 => fs.collection("users").add();
    // users컬렉션 목록 => fs.collection("users").get();
    // users컬렉션 수정 => fs.collection("users").update();
    // users컬렉션 삭제 => fs.collection("users").delete();
    //문서번호 자동생성 버전
    // Future<void> creatUser() async{
    //   Map<String , dynamic> user = {
    //     "name" : "홍길동",
    //     "age" : 30,
    //     "addr" : "인천",
    //     "cdate" : Timestamp.now()
    //   };
    //   await fs.collection("users").add(user);
    // }

    //문서 id를 직접생성 문서아이디 중복 x
    Future<void> creatUser() async {
      Map<String , dynamic> user = {
             "name" : "홍길동",
             "age" : 20,
             "addr" : "인천",
             "cdate" : Timestamp.now()
           };
           await fs.collection("users").doc("asd").set(user);
    }

    Future<void> readUser() async {
      //기본
      // final snapshot =  await fs.collection("users").get();

      final snapshot =  await fs.collection("users")
          // .where("age",isGreaterThan: 20)
          .where("age",isGreaterThanOrEqualTo: 20)
          .orderBy("age").get();

      // final snapshot =  await fs.collection("users").orderBy("age",descending: true).get();
      
      // print(snapshot.docs[0].data());
      for(var doc in snapshot.docs){
        Map<String ,dynamic> data = doc.data();
        print("docId : ${doc.id} , name: ${data["name"]}, age: ${data["age"]}" );
      }
    }

    Future<void> updataUser() async{
      await fs.collection("users").doc("I5x8r0KBhrINjDjAz9fR").update({
        "name" : "김철수",
        "age" : 23
      });
    }

    Future<void> deleteUser() async{
      await fs.collection("users").doc("asd").delete();
    }
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: (){
                creatUser();
              }, child: Text("삽입")),
              ElevatedButton(onPressed: (){
                readUser();
              }, child: Text("목록")),
              ElevatedButton(onPressed: (){
                updataUser();
              }, child: Text("수정")),
              ElevatedButton(onPressed: (){
                deleteUser();
              }, child: Text("삭제")),
            ],
          ),
        ),
      ),
    );
  }
}

