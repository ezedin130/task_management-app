import 'package:flutter/material.dart';

class Task {
  String? id;
  IconData? iconData;
  String? title;
  Color? bgColor;
  Color? iconColor;
  Color? btnColor;
  List<Map<String, dynamic>> desc;
  bool? isLast;
  num? left;
  num? done;
  Task({
    this.id,
    this.iconData,
    this.title,
    this.bgColor,
    this.iconColor,
    this.btnColor,
    this.left,
    this.done,
    List<Map<String, dynamic>>? desc,
    this.isLast = false,
  }) : desc = desc ?? [];
   Map<String, dynamic> toMap() {
    return {
      'title': title,
      'left': left,
      'done': done,
      'bgColor': bgColor?.value,
      'iconColor': iconColor?.value,
      'btnColor': btnColor?.value,
      'iconCodePoint': iconData?.codePoint,
      'iconFontFamily': iconData?.fontFamily,
      'desc': desc,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map, {String? id}) {
    return Task(
      id: id,
      title: map['title'],
      left: map['left'],
      done: map['done'],
      bgColor: map['bgColor'] != null ? Color(map['bgColor']) : null,
      iconColor: map['iconColor'] != null ? Color(map['iconColor']) : null,
      btnColor: map['btnColor'] != null ? Color(map['btnColor']) : null,
      iconData: map['iconCodePoint'] != null
          ? IconData(
              map['iconCodePoint'],
              fontFamily: map['iconFontFamily'] ?? 'MaterialIcons',
            )
          : null,
      desc: (map['desc'] as List?)?.cast<Map<String, dynamic>>() ?? [],
    );
  }
}
