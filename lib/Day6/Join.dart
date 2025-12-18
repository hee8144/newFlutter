import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // Firebase 초기화 설정
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SignUpPage(),
    );
  }
}

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  late FirebaseFirestore fs = FirebaseFirestore.instance;

  String gender = 'M';
  bool flg =false;
  TextEditingController _Id = TextEditingController();
  TextEditingController _pwd  = TextEditingController();
  TextEditingController _checkpwd  = TextEditingController();
  TextEditingController _name = TextEditingController();


  Future<void> creatUser() async{

    if(_pwd.text != _checkpwd.text){
      showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: Text("비밀번호를 확인해주세요"),
        );
      });
      return;
    }
    if(_Id.text.isEmpty || _pwd.text.isEmpty || _name.text.isEmpty || _checkpwd.text.isEmpty){
      showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: Text("모든칸을 입력해주셔야됩니다."),
        );
      });
      return;
    }
    await fs.collection("member").add({
      "memberId" :_Id.text,
      "pwd": _pwd.text,
      "name" : _name.text,
      "gender" : gender
    });
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text("회원가입 성공!"),
      );
    });
    _name.clear();
    _pwd.clear();
    _Id.clear();
    _checkpwd.clear();
  }

  Future<void> checkId() async{

    QuerySnapshot snap = await fs.collection("member").where("memberId",isEqualTo: _Id.text).get();

    if(snap.docs.isEmpty){
      showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: Text("사용가능한 아이디입니다."),
        );
      });
      setState(() {
        flg=true;
      });
    }else{
      showDialog(context: context, builder: (context) {
        return AlertDialog(
          title: Text("사용불가능한 아이디입니다."),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('회원가입'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(height: 10),

                // 아이디, 중복체크
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _Id,
                        decoration: InputDecoration(
                          labelText: '아이디',
                          hintText: '아이디를 입력하세요',
                          prefixIcon: Icon(Icons.person_outline),
                          filled: true,
                          fillColor: Colors.white,
                          enabled: !flg
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          checkId();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[300],
                          foregroundColor: Colors.black,
                        ),
                        child: Text('중복체크'),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                // 비밀번호
                TextField(
                  controller: _pwd,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: '비밀번호',
                    hintText: '비밀번호를 입력하세요',
                    prefixIcon: Icon(Icons.lock_outline),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 16),

                // 비밀번호 확인
                TextField(
                  controller: _checkpwd,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: '비밀번호 확인',
                    hintText: '비밀번호를 다시 입력하세요',
                    prefixIcon: Icon(Icons.lock_reset_outlined),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 16),
                // 이름
                TextField(
                  controller: _name,
                  decoration: InputDecoration(
                    labelText: '이름',
                    hintText: '홍길동',
                    prefixIcon: Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                // 성별
                Text(
                  '성별',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile(
                        title: Text('남자'),
                        value: 'M',
                        groupValue: gender,
                        onChanged: (value) {
                          setState(() {
                            gender = value!;
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile(
                        title: Text('여자'),
                        value: 'F',
                        groupValue: gender,
                        onChanged: (value) {
                          setState(() {
                            gender = value!;
                          });
                        },
                        dense: true,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                // 회원가입 버튼
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: flg ? creatUser : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      '회원가입',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}