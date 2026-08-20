import 'package:flutter/material.dart';
import '../models/lecture.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';

class LecturesScreen extends StatelessWidget {
  final ValueChanged<Lecture> onOpen;
  const LecturesScreen({super.key, required this.onOpen});
  @override Widget build(BuildContext context)=>_Frame(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const TopBar(title:'My Lectures',subtitle:'All organized lecture PDFs in one place.'),
    const SizedBox(height:24),
    Row(children:[
      Expanded(child:TextField(decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search by lecture, course or date...'))),
      const SizedBox(width:12),
      OutlinedButton.icon(onPressed:(){},icon:const Icon(Icons.filter_list),label:const Text('Filter')),
    ]),
    const SizedBox(height:18),
    AppCard(child:Column(children:MockData.lectures.map((l)=>_tile(context,l)).toList())),
  ]));
  Widget _tile(BuildContext context,Lecture l)=>InkWell(onTap:()=>onOpen(l),borderRadius:BorderRadius.circular(14),child:Container(padding:const EdgeInsets.symmetric(vertical:14),decoration:const BoxDecoration(border:Border(bottom:BorderSide(color:AppColors.border))),child:Row(children:[
    Container(width:52,height:60,decoration:BoxDecoration(color:const Color(0xFF26152E),borderRadius:BorderRadius.circular(12)),child:const Icon(Icons.picture_as_pdf_rounded,color:Color(0xFFFF6575))),
    const SizedBox(width:14),
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(l.title,style:const TextStyle(fontWeight:FontWeight.w800)),const SizedBox(height:5),Text('${l.course} • ${l.date} • ${l.pages} pages',style:const TextStyle(color:AppColors.muted,fontSize:11))])),
    Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:6),decoration:BoxDecoration(color:AppColors.green.withOpacity(.1),borderRadius:BorderRadius.circular(20)),child:Text(l.status,style:const TextStyle(color:AppColors.green,fontSize:10,fontWeight:FontWeight.w700))),
    const SizedBox(width:15),const Icon(Icons.download_rounded,color:AppColors.muted),const SizedBox(width:7),const Icon(Icons.chevron_right,color:AppColors.muted),
  ])));
}
class _Frame extends StatelessWidget{final Widget child;const _Frame({required this.child});@override Widget build(BuildContext c)=>SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(34,28,34,40),child:child));}
