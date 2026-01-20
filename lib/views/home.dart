import 'package:final2/controllres/auth_controller.dart';
import 'package:final2/controllres/note_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:final2/views/notes_list.dart';

class Home extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final NotesController notesController = Get.put(NotesController());

  Container buildListTile(BuildContext context, String txt, IconData icon, Widget page) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        title: Text(txt),
        leading: Icon(icon, color: Colors.deepPurple),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Get.to(() => page),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        width: MediaQuery.of(context).size.width / 2 + 50,
        child: Container(
          color: Colors.grey[50],
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: Colors.deepPurple,
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(() => Text(
                      authController.user?.email ?? 'مستخدم',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    )),
                  ],
                ),
              ),
              SizedBox(height: 10),
              buildListTile(context, "جميع الملاحظات", Icons.notes, NotesList()),
              buildListTile(context, "مهم", Icons.star, NotesList()),
              buildListTile(context, "الإعدادات", Icons.settings, NotesList()),
              Divider(thickness: 1),
              ListTile(
                title: Text("تسجيل الخروج"),
                leading: Icon(Icons.logout, color: Colors.red),
                onTap: () => authController.logout(),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("المفكرة الذكية"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.note_add,
              size: 80,
              color: Colors.deepPurple[300],
            ),
            SizedBox(height: 20),
            Text(
              "مرحباً بك في المفكرة",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "يمكنك إضافة وتعديل وحذف ملاحظاتك بسهولة",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                ),
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              onPressed: () {
                Get.to(() => NotesList());
              },
              child: Text(
                "إبدأ بإضافة ملاحظات",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.add),
        onPressed: () {
          Get.to(() => NotesList());
        },
      ),
    );
  }
}