import 'package:flutter/material.dart';

class ConstantData {
  static List<PriorityModel> priorityList = [
    PriorityModel(priority: 0, color: Colors.grey, title: 'None'),
    PriorityModel(priority: 1, color: Colors.amber, title: 'Low'),
    PriorityModel(priority: 2, color: Colors.orange, title: 'Medium'),
    PriorityModel(priority: 3, color: Colors.red, title: 'High'),
  ];

  static List<TagsModel> tags = [
    TagsModel(id: 1, color: Color(0XFFDC3545), tagName: "Work"),
    TagsModel(id: 2, color: Color.fromARGB(255, 39, 86, 255), tagName: "Personal"),
    TagsModel(id: 3, color: Color(0XFFF38633), tagName: "Friends"),
  ];
}

class PriorityModel {
  final int priority;
  final Color color;
  final String title;
  PriorityModel({
    required this.priority,
    required this.color,
    required this.title,
  });
}

class TagsModel {
  final int id;
  final Color color;
  final String tagName;
  TagsModel({required this.id, required this.color, required this.tagName});
}
