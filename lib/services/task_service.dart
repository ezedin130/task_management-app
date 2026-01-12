import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task_management_app/model/tasks.dart';

class FirebaseService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _tasksCollectionForUser(
    String uid,
  ) {
    return _db.collection('users').doc(uid).collection('tasks');
  }
  Map<String, dynamic> _serializeSubtask(Map<String, dynamic> sub) {
    final result = <String, dynamic>{};
    sub.forEach((key, value) {
      if (value is Color) {
        result[key] = value.value;
      } else {
        result[key] = value;
      }
    });
    return result;
  }
  Map<String, dynamic> _deserializeSubtask(Map<String, dynamic> sub) {
    final result = <String, dynamic>{};
    sub.forEach((key, value) {
      if ((key == 'tlColor' || key == 'bgColor' || key == 'color') &&
          value is int) {
        result[key] = Color(value);
      } else {
        result[key] = value;
      }
    });
    return result;
  }
  Future<String> addTask(Task task) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user. Sign in before adding tasks.');
    }
    final serialDesc = task.desc.map((s) => _serializeSubtask(s)).toList();
    final docRef = await _tasksCollectionForUser(user.uid).add({
      'title': task.title,
      'left': task.left,
      'done': task.done,
      'bgColor': task.bgColor?.value,
      'iconColor': task.iconColor?.value,
      'btnColor': task.btnColor?.value,
      'iconCodePoint': task.iconData?.codePoint,
      'iconFontFamily': task.iconData?.fontFamily,
      'isLast': task.isLast ?? false,
      'desc': serialDesc,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  Stream<List<Task>> getTasks() {
    final user = _auth.currentUser;
    if (user == null) {
      return const Stream<List<Task>>.empty();
    }

    return _tasksCollectionForUser(user.uid).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        final rawDesc = (data['desc'] as List?) ?? [];
        final List<Map<String, dynamic>> descList = rawDesc.map((d) {
          if (d is Map<String, dynamic>) return _deserializeSubtask(d);
          if (d is Map) {
            return _deserializeSubtask(Map<String, dynamic>.from(d));
          }
          return <String, dynamic>{};
        }).toList();

        return Task(
          id: doc.id,
          title: data['title'],
          left: data['left'] ?? 0,
          done: data['done'] ?? 0,
          bgColor: Color(data['bgColor']),
          iconColor: Color(data['iconColor']),
          btnColor: Color(data['btnColor']),
          isLast: data['isLast'] ?? false,
          desc: descList,
          iconData: data['iconCodePoint'] != null
              ? IconData(
                  data['iconCodePoint'],
                  fontFamily: data['iconFontFamily'] ?? 'MaterialIcons',
                )
              : null,
        );
      }).toList();
    });
  }

  Future<void> updateTask(
    String taskId,
    List<Map<String, dynamic>> subtasks,
  ) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('No authenticated user. Sign in before updating tasks.');
    }
    final serial = subtasks.map((s) => _serializeSubtask(s)).toList();
    await _tasksCollectionForUser(user.uid).doc(taskId).update({
      'desc': serial,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
