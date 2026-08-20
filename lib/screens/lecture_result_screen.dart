import 'package:flutter/material.dart';
import '../models/lecture.dart';
import '../theme/app_theme.dart';
import '../services/pdf_service.dart';

class LectureResultScreen extends StatefulWidget{
 final Lecture lecture; final VoidCallback onBack;
 const LectureResultScreen({super.key,required this.lecture,required this.onBack});
 @override State<LectureResultScreen> createState()=>_LectureResultScreenState();
}
class _LectureResultScreenState extends State<LectureResultScreen>{
 bool exporting=false;
 Future<void> export()async{
  setState(()=>exporting=true);
  try{
   final bytes=await PdfService.buildLecturePdf(widget.lecture);
   await PdfService.shareOrSavePdf(bytes,widget.lecture.title.replaceAll(' ','_'));
  }catch(e){
   if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('PDF export failed: $e')));
  }finally{if(mounted)setState(()=>exporting=false);}
 }
 @override Widget build(BuildContext c){
  final l=widget.lecture;
  return SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(34,28,34,40),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Row(children:[IconButton(onPressed:widget.onBack,icon:const Icon(Icons.arrow_back_rounded,color:AppColors.muted)),const SizedBox(width:4),const Text('My Lectures',style:TextStyle(color:AppColors.muted,fontSize:12)),const Text('  /  ',style:TextStyle(color:AppColors.muted)),Text(l.title,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700)),const Spacer(),AppGradientButton(label:exporting?'Exporting...':'Download PDF',icon:Icons.download_rounded,onPressed:exporting?null:export)]),
   const SizedBox(height:22),
   AppCard(child:Row(children:[
    Container(width:64,height:78,decoration:BoxDecoration(color:const Color(0xFF29152C),borderRadius:BorderRadius.circular(14)),child:const Icon(Icons.picture_as_pdf_rounded,color:Color(0xFFFF6875),size:34)),
    const SizedBox(width:16),
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(l.title,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w900)),const SizedBox(height:6),Text('${l.course} • ${l.date} • ${l.duration} • ${l.pages} pages',style:const TextStyle(color:AppColors.muted,fontSize:11))])),
    Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:7),decoration:BoxDecoration(color:AppColors.green.withOpacity(.1),borderRadius:BorderRadius.circular(20)),child:const Text('PDF READY',style:TextStyle(color:AppColors.green,fontSize:10,fontWeight:FontWeight.w800))),
   ])),
   const SizedBox(height:18),
   LayoutBuilder(builder:(_,box){
    final preview=_PdfPreview(l:l);
    final info=Column(children:[
      AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('AI Organization',style:TextStyle(fontSize:15,fontWeight:FontWeight.w800)),const SizedBox(height:14),_check('Audio transcript extracted'),_check('Whiteboard content analyzed'),_check('Semantic similarity matching completed'),_check('Related sections merged'),_check('Final PDF generated')])) ,
      const SizedBox(height:16),
      AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('What is inside?',style:TextStyle(fontSize:15,fontWeight:FontWeight.w800)),const SizedBox(height:12),...l.topics.map((x)=>Padding(padding:const EdgeInsets.only(bottom:8),child:Row(children:[const Icon(Icons.circle,color:AppColors.purple2,size:6),const SizedBox(width:9),Expanded(child:Text(x,style:const TextStyle(fontSize:10.5,color:AppColors.muted)))]))) ])),
    ]);
    if(box.maxWidth<950)return Column(children:[preview,const SizedBox(height:18),info]);
    return Row(crossAxisAlignment:CrossAxisAlignment.start,children:[Expanded(flex:3,child:preview),const SizedBox(width:18),Expanded(flex:2,child:info)]);
   })
  ])));
 }
 Widget _check(String s)=>Padding(padding:const EdgeInsets.only(bottom:10),child:Row(children:[const Icon(Icons.check_circle_rounded,color:AppColors.green,size:17),const SizedBox(width:9),Expanded(child:Text(s,style:const TextStyle(fontSize:10.5)))]));
}
class _PdfPreview extends StatelessWidget{
 final Lecture l; const _PdfPreview({required this.l});
 @override Widget build(BuildContext c)=>AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Row(children:[const Icon(Icons.visibility_outlined,color:AppColors.purple2,size:18),const SizedBox(width:8),const Text('PDF Preview',style:TextStyle(fontSize:15,fontWeight:FontWeight.w800)),const Spacer(),Text('${l.pages} pages',style:const TextStyle(color:AppColors.muted,fontSize:10))]),
  const SizedBox(height:16),
  Container(
   constraints:const BoxConstraints(minHeight:610),
   decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(8),boxShadow:[BoxShadow(color:Colors.black.withOpacity(.3),blurRadius:25)]),
   padding:const EdgeInsets.fromLTRB(46,40,46,36),
   child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Container(height:8,width:95,decoration:BoxDecoration(color:AppColors.purple,borderRadius:BorderRadius.circular(8))),
    const SizedBox(height:30),
    Text(l.course,style:const TextStyle(color:Color(0xFF777083),fontSize:10,fontWeight:FontWeight.w700)),
    const SizedBox(height:8),
    Text(l.title,style:const TextStyle(color:Color(0xFF171221),fontSize:27,fontWeight:FontWeight.w900)),
    const SizedBox(height:9),
    Text('${l.date}  •  ${l.duration}',style:const TextStyle(color:Color(0xFF8B8793),fontSize:9)),
    const SizedBox(height:30),
    Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:const Color(0xFFF3F0FB),borderRadius:BorderRadius.circular(10)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Lecture Summary',style:TextStyle(color:Color(0xFF5B21B6),fontSize:12,fontWeight:FontWeight.w800)),const SizedBox(height:8),Text(l.summary,style:const TextStyle(color:Color(0xFF4C4656),fontSize:10,height:1.55))])),
    const SizedBox(height:24),
    const Text('Key Topics',style:TextStyle(color:Color(0xFF171221),fontSize:13,fontWeight:FontWeight.w800)),
    const SizedBox(height:10),
    ...l.topics.take(4).map((x)=>Padding(padding:const EdgeInsets.only(bottom:7),child:Row(children:[Container(width:5,height:5,decoration:const BoxDecoration(color:AppColors.purple,shape:BoxShape.circle)),const SizedBox(width:8),Expanded(child:Text(x,style:const TextStyle(color:Color(0xFF4C4656),fontSize:9.5)))]))),
    const Spacer(),
    const Divider(color:Color(0xFFE8E3EF)),
    const SizedBox(height:7),
    const Text('Generated by Smart Lecture Assistant',style:TextStyle(color:Color(0xFFAAA4B3),fontSize:8)),
   ]),
  )
 ]));
}
