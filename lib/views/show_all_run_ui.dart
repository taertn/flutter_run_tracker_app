import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:flutter_run_tracker_app/service/supabase_service.dart';
import 'package:flutter_run_tracker_app/views/add_run_ui.dart';
import 'package:flutter_run_tracker_app/views/update_delete_run_ui.dart';

class ShowAllRunUi extends StatefulWidget {
  const ShowAllRunUi({super.key});

  @override
  State<ShowAllRunUi> createState() => _ShowAllRunUiState();
}

class _ShowAllRunUiState extends State<ShowAllRunUi> {
  List<Run> runs = [];

  //สร้าง instance ของ SupabaseService เพื่อเรียกใช้เมธอดต่างๆ ที่เขียนไว้ใน SupabaseService
  final service = SupabaseService();

  //สร้างเมธอดเพื่อดึงข้อมูลทั้งหมดจาก Supabase ผ่านทาง SupabaseService
  void loadAllRun() async {
    //สร้างตัวแปรเพื่อรับข้อมูลทั้งหมดที่ได้จาก Supabase ผ่านทางเมธอด getAllFood() ใน SupabaseService
    final data = await service.getAllRun();
    //กำหนดค่าให้กับตัวแปร foods
    setState(() {
      runs = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadAllRun();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF090359),
        title: Text(
          'RUN TRACKER',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 40),
            Image.asset(
              'assets/images/run_img.png',
              width: 180,
              height: 180,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                  //จำนวนรายการที่จะแสดงใน ListView
                  itemCount: runs.length,
                  //การสร้าง หน้าตา สำหรับแต่ละรายการใน ListView
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(
                          left: 30, right: 30, top: 5, bottom: 5),
                      child: ListTile(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => UpdateDeleteRunUi(
                                run: runs[index],
                              ),
                            ),
                          ).then((value) {
                            loadAllRun();
                          });
                        },
                        leading: Image.asset(
                          'assets/images/logo.png',
                        ),
                        trailing: Icon(
                          Icons.info,
                          color: Color.fromARGB(255, 227, 110, 110),
                        ),
                        title: Text(
                          'วิ่งที่ไหน: ${runs[index].runWhere}',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        subtitle: Text(
                          'วิ่งกับใคร: ${runs[index].runPerson}',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        tileColor: index % 2 == 0
                            ? Color.fromARGB(255, 126, 117, 244)
                            : Color.fromARGB(255, 208, 204, 251),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddRunUi(),
              )).then((value) {
            loadAllRun();
          });
        },
        backgroundColor: Color(0xFF090359),
        child: Icon(
          Icons.add,
          color: Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
