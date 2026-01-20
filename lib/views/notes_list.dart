import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllres/note_controller.dart';

class NotesList extends StatelessWidget {
  final NotesController notesController = Get.find<NotesController>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();
  final RxBool isImportant = false.obs;
  final RxString editId = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إدارة الملاحظات"),
        backgroundColor: Colors.deepPurple[300],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "عنوان الملاحظة",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: contentController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "محتوى الملاحظة",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Obx(() => Checkbox(
                  value: isImportant.value,
                  onChanged: (value) => isImportant.value = value!,
                )),
                Text("مهم"),
                Spacer(),
                Obx(() => ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty &&
                        contentController.text.isNotEmpty) {
                      if (editId.value.isEmpty) {
                        notesController.addNote(
                          titleController.text,
                          contentController.text,
                          isImportant.value,
                        );
                      } else {
                        notesController.updateNote(
                          editId.value,
                          titleController.text,
                          contentController.text,
                          isImportant.value,
                        );
                        editId.value = '';
                      }
                      titleController.clear();
                      contentController.clear();
                      isImportant.value = false;
                    } else {
                      Get.snackbar('خطأ', 'يرجى ملء جميع الحقول');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: Text(editId.value.isEmpty ? "إضافة" : "تعديل"),
                )),
              ],
            ),
            SizedBox(height: 20),
            Obx(() => Text(
              "عدد الملاحظات: ${notesController.notes.length}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            )),
            SizedBox(height: 10),
            Expanded(
              child: Obx(() {
                if (notesController.notes.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.note_add,
                          size: 60,
                          color: Colors.grey[400],
                        ),
                        SizedBox(height: 10),
                        Text(
                          "لا توجد ملاحظات",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: notesController.notes.length,
                  itemBuilder: (context, index) {
                    final note = notesController.notes[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: note['important']
                              ? Colors.orange[100]
                              : Colors.deepPurple[100],
                          child: Text("${index + 1}"),
                        ),
                        title: Text(
                          note['title'],
                          style: TextStyle(
                            fontWeight: note['important']
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        subtitle: Text(note['content']),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (note['important'])
                              Icon(Icons.star, color: Colors.orange),
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                editId.value = note['id'];
                                titleController.text = note['title'];
                                contentController.text = note['content'];
                                isImportant.value = note['important'];
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                Get.defaultDialog(
                                  title: "تأكيد الحذف",
                                  middleText: "هل أنت متأكد من حذف هذه الملاحظة؟",
                                  textConfirm: "نعم",
                                  textCancel: "لا",
                                  confirmTextColor: Colors.white,
                                  onConfirm: () {
                                    notesController.deleteNote(note['id']);
                                    Get.back();
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}