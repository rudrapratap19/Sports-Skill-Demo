import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

Widget buildSkillImage(String base64Image) {
  final uriRegex = RegExp(r'data:image/[^;]+;base64,');
  final cleanedBase64 = base64Image.replaceAll(uriRegex, '');
  Uint8List bytes = base64Decode(cleanedBase64);
  return Image.memory(bytes, fit: BoxFit.cover);
}