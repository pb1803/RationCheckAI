import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class Intelligence {
 String endpoint=kIsWeb?Uri.base.origin:'';
 bool enabled=false;
 String get api=>endpoint.replaceFirst(RegExp(r'/$'),'');
 Future<String> scan(XFile image) async {
  if(kIsWeb){
   if(endpoint.isEmpty)throw StateError('OCR server not configured');
   final bytes=await image.readAsBytes();
   if(bytes.length>8*1024*1024)throw StateError('Maximum image size is 8 MB');
   final r=await http.post(Uri.parse('$api/api/ocr'),headers:{'Content-Type':'application/json'},body:jsonEncode({'image':base64Encode(bytes)})).timeout(const Duration(seconds:35));
   if(r.statusCode!=200)throw StateError('Document could not be read');
   return (jsonDecode(r.body) as Map)['text'] as String;
  }
  final input=InputImage.fromFilePath(image.path);
  final recognizer=TextRecognizer(script:TextRecognitionScript.devanagiri);
  final latin=TextRecognizer(script:TextRecognitionScript.latin);
  try{
   final results=await Future.wait([recognizer.processImage(input),latin.processImage(input)]);
   return results[0].text+'\n'+results[1].text;
  }finally{await recognizer.close();await latin.close();}
 }
 Future<Map<String,dynamic>?> chat(String text,String lang,Map<String,dynamic> context,List<String> history) async {
  if(!enabled||endpoint.isEmpty)return null;
  final u=Uri.tryParse(api);if(u==null||!(u.scheme=='https'||(u.scheme=='http'&&['localhost','127.0.0.1','10.0.2.2'].contains(u.host))))return null;
  try{final r=await http.post(Uri.parse('$api/api/chat'),headers:{'Content-Type':'application/json'},body:jsonEncode({'text':text,'lang':lang,'context':context,'history':history})).timeout(const Duration(seconds:25));if(r.statusCode!=200)return null;return Map<String,dynamic>.from(jsonDecode(r.body) as Map);}catch(_){return null;}
 }
}
