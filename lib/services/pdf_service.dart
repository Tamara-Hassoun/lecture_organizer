import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/lecture.dart';

class PdfService {
  static Future<Uint8List> buildLecturePdf(Lecture l) async {
    final doc = pw.Document();
    doc.addPage(pw.MultiPage(
      pageTheme: const pw.PageTheme(pageFormat: PdfPageFormat.a4, margin: pw.EdgeInsets.all(42)),
      build: (_) => [
        pw.Container(
          padding: const pw.EdgeInsets.all(24),
          decoration: pw.BoxDecoration(
            color: PdfColor.fromHex('#F3F0FB'),
            borderRadius: pw.BorderRadius.circular(12),
          ),
          child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
            pw.Text(l.course, style: pw.TextStyle(color: PdfColor.fromHex('#6D28D9'), fontSize: 11)),
            pw.SizedBox(height: 8),
            pw.Text(l.title, style: pw.TextStyle(fontSize: 25, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 7),
            pw.Text('${l.date} • ${l.duration} • ${l.pages} pages', style: pw.TextStyle(color: PdfColor.fromHex('#777083'), fontSize: 9)),
          ]),
        ),
        pw.SizedBox(height: 24),
        pw.Text('Lecture Summary', style: pw.TextStyle(fontSize: 16, color: PdfColor.fromHex('#6D28D9'), fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 9),
        pw.Text(l.summary, style: const pw.TextStyle(fontSize: 10, lineSpacing: 3)),
        pw.SizedBox(height: 20),
        pw.Text('Key Topics', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 9),
        ...l.topics.map((x)=>pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 7),
          child: pw.Row(children:[
            pw.Container(width:5,height:5,decoration:pw.BoxDecoration(color:PdfColor.fromHex('#7C3AED'),shape:pw.BoxShape.circle)),
            pw.SizedBox(width:8),pw.Expanded(child:pw.Text(x,style:const pw.TextStyle(fontSize:10)))
          ])
        )),
        pw.SizedBox(height: 20),
        pw.Divider(),
        pw.SizedBox(height: 10),
        pw.Text('This PDF was automatically organized using semantic matching between the lecture audio, whiteboard content and uploaded files.',style:pw.TextStyle(fontSize:8,color:PdfColor.fromHex('#8B879C'))),
      ],
    ));
    return doc.save();
  }

  static Future<void> shareOrSavePdf(Uint8List bytes,String fileName) async {
    await Printing.sharePdf(bytes: bytes, filename: '$fileName.pdf');
  }
}
