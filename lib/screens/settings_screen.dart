import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';

class SettingsScreen extends StatefulWidget{const SettingsScreen({super.key});@override State<SettingsScreen> createState()=>_SettingsScreenState();}
class _SettingsScreenState extends State<SettingsScreen>{
 bool auto=true, notify=true, dark=true; double summary=.65;
 @override Widget build(BuildContext c)=>_Frame(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const TopBar(title:'Settings',subtitle:'Customize your Smart Lecture Assistant.',search:false),const SizedBox(height:24),
 Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Expanded(flex:3,child:AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('AI Preferences',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800)),const SizedBox(height:5),const Text('Control how the final lecture PDF is generated.',style:TextStyle(color:AppColors.muted,fontSize:10.5)),
   const SizedBox(height:22),const Text('Summary length',style:TextStyle(fontWeight:FontWeight.w700,fontSize:12)),Slider(value:summary,onChanged:(v)=>setState(()=>summary=v),activeColor:AppColors.purple2),const SizedBox(height:10),
   _switch('Generate AI summary automatically',auto,(v)=>setState(()=>auto=v)),_switch('Notify me when PDF is ready',notify,(v)=>setState(()=>notify=v)),_switch('Dark appearance',dark,(v)=>setState(()=>dark=v)),
  ]))),
  const SizedBox(width:18),
  Expanded(child:AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Storage',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800)),const SizedBox(height:18),ClipRRect(borderRadius:BorderRadius.circular(20),child:const LinearProgressIndicator(value:.34,minHeight:8,color:AppColors.purple2,backgroundColor:Color(0xFF202943))),const SizedBox(height:8),const Text('17.2 GB of 50 GB used',style:TextStyle(color:AppColors.muted,fontSize:10.5)),const SizedBox(height:20),const Divider(color:AppColors.border),const SizedBox(height:15),const Text('Output format',style:TextStyle(fontWeight:FontWeight.w700,fontSize:12)),const SizedBox(height:8),Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:AppColors.surface2,borderRadius:BorderRadius.circular(12)),child:const Row(children:[Icon(Icons.picture_as_pdf,color:Color(0xFFFF6B78),size:19),SizedBox(width:9),Text('PDF',style:TextStyle(fontWeight:FontWeight.w700))]))]))),
 ]),
 ]));
 Widget _switch(String t,bool v,ValueChanged<bool> f)=>Padding(padding:const EdgeInsets.symmetric(vertical:7),child:Row(children:[Expanded(child:Text(t,style:const TextStyle(fontSize:11.5))),Switch(value:v,onChanged:f,activeColor:AppColors.purple2)]));
}
class _Frame extends StatelessWidget{final Widget child;const _Frame({required this.child});@override Widget build(BuildContext c)=>SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(34,28,34,40),child:child));}
