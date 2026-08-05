import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // ตรวจสอบว่า import แล้ว

void main() {
  runApp(const MyApp()); // บอกให้ Flutter รันวิดเจ็ต MyApp ของเรา
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Constructor

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // ใช้ const หาก home เป็น const
      debugShowCheckedModeBanner: false, // ทางเลือก: ซ่อน debug banner
      home: MyHomePage(), // ใช้ const หาก MyHomePage สามารถเป็น const ได้
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'), // อัปเดต title
        backgroundColor: Colors.teal, // เปลี่ยนสีตามต้องการ
      ),
      body: Padding(
        // คง Padding ไว้สำหรับระยะห่างโดยรวม
        padding: EdgeInsets.all(16.0),
        child: Row(
          // Row สำหรับ Icon และ Text Column
          children: <Widget>[
            const Icon(Icons.account_circle, size: 50, color: Colors.indigo),
            const SizedBox(width: 16),
            Expanded(
              // ห่อ Column ด้วย Expanded
              child: Row(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Container(color: Colors.red, height: 100),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(color: Colors.green, height: 100),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(color: Colors.blue, height: 100),
                  ),

                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
