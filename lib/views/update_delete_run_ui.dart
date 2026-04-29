// ignore_for_file: must_be_immutable, use_build_context_synchronously, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:flutter_run_tracker_app/service/supabase_service.dart';

class UpdateDeleteRunUi extends StatefulWidget {
  //สรา้งตัวแปรสำหรับรับข้อมูลจากหน้าที่เรียกใช้ เช่น id, foodName, calories, foodDate
  Run? run;

  //เอาตัวแปรที่สร้างมารับค่า
  UpdateDeleteRunUi({
    super.key,
    this.run,
  });
  @override
  State<UpdateDeleteRunUi> createState() => _UpdateDeleteRunUiState();
}

class _UpdateDeleteRunUiState extends State<UpdateDeleteRunUi> {
  TextEditingController runWhereCtrl = TextEditingController();
  TextEditingController runPersonCtrl = TextEditingController();
  TextEditingController runDistanceCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    runWhereCtrl.text = widget.run!.runWhere;
    runPersonCtrl.text = widget.run!.runPerson;
    runDistanceCtrl.text = widget.run!.runDistance.toString();
  }

  void editRun() async {
    // 1. Validate ข้อมูลเหมือนเดิม
    if (runWhereCtrl.text.isEmpty ||
        runPersonCtrl.text.isEmpty ||
        runDistanceCtrl.text.isEmpty) {
      // ... โค้ดแจ้งเตือนเดิม ...
      return;
    }

    // 2. แพ๊คข้อมูล (จุดที่ต้องแก้: ใส่ id เพิ่มเข้าไปด้วย)
    Run run = Run(
      id: widget.run!.id,
      runWhere: runWhereCtrl.text,
      runPerson: runPersonCtrl.text,
      runDistance: int.parse(runDistanceCtrl.text),
    );

    // 3. ส่งไป Update
    final service = SupabaseService();
    await service.updateRun(widget.run!.id!, run);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('บันทึกข้อมูลเรียบร้อยแล้ว'),
        backgroundColor: Color.fromARGB(255, 102, 236, 102),
        duration: Duration(seconds: 2),
      ),
    );
    Navigator.pop(context);
  }

  Future<void> delRun() async {
    //แสดง Dialog เพื่อยืนยันการลบข้อมูล
    await showDialog(
        //dialog จะอยู่บนหน้าจอปัจจุบัน ดังนั้นต้องส่ง context ของหน้าจอปัจจุบันไปด้วย
        context: context,
        //หน้าตา Dialog
        builder: (context) => AlertDialog(
                //หัวข้อของ Dialog
                title: Text('ยืนยันการลบข้อมูล'),
                //เนื้อหาของ Dialog
                content: Text('คุณต้องการลบข้อมูลนี้จริงหรือไม่?'),
                //ปุ่มคำสั่งใน Dialog
                actions: [
                  //ปุ่มยกเลิกเพื่อปิด Dialog โดยไม่ทำอะไร
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); //ปิด Dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 236, 110, 102),
                    ),
                    child: Text(
                      'ยกเลิก',
                      style: TextStyle(
                        color: Color.fromARGB(255, 67, 67, 67),
                      ),
                    ),
                  ),
                  //ปุ่มยืนยันการลบข้อมูลจริง ออกจาก Supabase ผ่านทาง Services
                  ElevatedButton(
                    onPressed: () async {
                      //เรียกใช้เมธอดลบข้อมูลใน Supabase ผ่านทาง SupabaseService โดยส่ง id ของข้อมูลที่ต้องการลบไปด้วย
                      final service = SupabaseService();
                      await service.deleteRun(widget.run!.id!);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('ลบข้อมูลเรียบร้อยแล้ว'),
                          backgroundColor: Color.fromARGB(255, 102, 236, 102),
                          duration: Duration(seconds: 2),
                        ),
                      );
                      Navigator.pop(context); //ปิด Dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 102, 236, 102),
                    ),
                    child: Text(
                      'ยืนยันลบข้อมูล',
                      style: TextStyle(
                        color: Color.fromARGB(255, 67, 67, 67),
                      ),
                    ),
                  )
                ]));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF090359),
        title: Text(
          'Run Tracker (แก้ไข/ลบ)',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Color.fromARGB(255, 223, 223, 223),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      //ส่วนของ Body
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 40, bottom: 50, left: 40, right: 40),
          child: Center(
            child: Column(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งที่ไหน',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runWhereCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'สวนสาธารณะ, สนามกีฬา, หรือ อื่นๆ',
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งกับใคร',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runPersonCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'เช่น เพื่อน 3 คน, แฟน, หรือ อื่นๆ',
                  ),
                ),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ระยะทาง',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
                TextField(
                  controller: runDistanceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    hintText: 'เช่น 1, 5, 11, หรือ อื่นๆ',
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    editRun(); //เรียกใช้เมธอด บันทึกแก้ไขข้อมูล
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 76, 160, 86),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                  ),
                  child: Text(
                    'บันทึกแก้ไขข้อมูล',
                    style: TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontSize: 18,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    delRun().then((value) {
                      Navigator.pop(context);
                    }); //เรียกใช้เมธอด ลบข้อมูล
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 223, 84, 84),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                  ),
                  child: Text(
                    'ลบข้อมูล',
                    style: TextStyle(
                      color: Color.fromARGB(255, 255, 255, 255),
                      fontSize: 18,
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
