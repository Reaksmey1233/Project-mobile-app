import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app2/Screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  int qty= 0;

   void initState(){
    qty=1;
    super.initState();
    
  }
  void increase(){
    qty ++;
    setState(() { });
    print(qty);

  }
    void decrease(){
    qty --;
    setState(() { });
    print(qty);
    
  }

  void _goBackToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }
    
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBackToLogin,
        ),
      ),
      body: Column(children: [
        Container(
          width: 100,
          height: 100,
          color: Colors.green,
          alignment: Alignment.center,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          child: Text(qty.toString(),style: TextStyle(color:Colors.white, fontSize: 24,),)
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(onPressed: decrease,icon: Icon(Icons.remove)),
            SizedBox(width: 20,),
              IconButton(onPressed: increase,icon: Icon(Icons.add))
          ],
        ),
        const SizedBox(height: 30),
        // Test social login buttons to verify image loading
      
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _goBackToLogin,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          child: const Text('Back to Login'),
        ),
      ],),
    );
  }
}