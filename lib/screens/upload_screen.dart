import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';

class UploadScreen extends StatefulWidget{const UploadScreen({super.key});@override State<UploadScreen> createState()=>_UploadScreenState();}
class _UploadScreenState extends State<UploadScreen>{
  final List<PlatformFile> audio=[], images=[], docs=[];
  final title=TextEditingController(), course=TextEditingController(), doctor=TextEditingController();
  Future<void> pick(List<PlatformFile> target,FileType type,{bool multi=false})async{
    final r=await FilePicker.platform.pickFiles(type:type,allowMultiple:multi);
    if(r!=null)setState(()=>target.addAll(r.files));
  }
  @override Widget build(BuildContext context)=>SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(34,28,34,40),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const TopBar(title:'Upload New Lecture',subtitle:'Add your lecture sources and let AI organize everything automatically.',search:false),
    const SizedBox(height:24),
    Row(children:[Expanded(child:_field('Course name','Artificial Intelligence',course)),const SizedBox(width:12),Expanded(child:_field('Lecture title','Neural Networks',title)),const SizedBox(width:12),Expanded(child:_field('Instructor','Dr. Ahmed',doctor))]),
    const SizedBox(height:20),
    Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Expanded(child:_UploadBox(title:'Audio Recording',sub:'MP3, WAV, M4A',icon:Icons.graphic_eq_rounded,color:AppColors.purple2,files:audio,onPick:()=>pick(audio,FileType.audio))),
      const SizedBox(width:14),
      Expanded(child:_UploadBox(title:'Whiteboard Images',sub:'JPG, PNG — multiple files',icon:Icons.image_outlined,color:AppColors.cyan,files:images,onPick:()=>pick(images,FileType.image,multi:true))),
      const SizedBox(width:14),
      Expanded(child:_UploadBox(title:'Additional Files',sub:'PDF, PPTX, DOCX',icon:Icons.description_outlined,color:AppColors.green,files:docs,onPick:()=>pick(docs,FileType.custom,multi:true))),
    ]),
    const SizedBox(height:20),
    AppCard(child:Row(children:[
      const Icon(Icons.auto_awesome,color:AppColors.purple2),const SizedBox(width:12),
      const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('What happens next?',style:TextStyle(fontWeight:FontWeight.w800)),SizedBox(height:4),Text('Speech-to-text, OCR, semantic matching and PDF generation happen automatically. You do not need to format the lecture manually.',style:TextStyle(color:AppColors.muted,fontSize:11,height:1.45))])),
      AppGradientButton(label:'Start Processing',icon:Icons.play_arrow_rounded,onPressed:(){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Connect this action to your existing AI backend.')));}),
    ])),
  ])));
  Widget _field(String label,String hint,TextEditingController c)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(fontSize:11.5,fontWeight:FontWeight.w700)),const SizedBox(height:7),TextField(controller:c,decoration:InputDecoration(hintText:hint))]);
}
class _UploadBox extends StatelessWidget{
 final String title,sub;final IconData icon;final Color color;final List<PlatformFile> files;final VoidCallback onPick;
 const _UploadBox({required this.title,required this.sub,required this.icon,required this.color,required this.files,required this.onPick});
 @override Widget build(BuildContext c)=>AppCard(child:Column(children:[
   Container(width:60,height:60,decoration:BoxDecoration(shape:BoxShape.circle,color:color.withOpacity(.1),border:Border.all(color:color.withOpacity(.35))),child:Icon(icon,color:color,size:27)),
   const SizedBox(height:14),Text(title,style:const TextStyle(fontSize:16,fontWeight:FontWeight.w800)),const SizedBox(height:5),Text(sub,style:const TextStyle(color:AppColors.muted,fontSize:10.5)),
   const SizedBox(height:17),OutlinedButton.icon(onPressed:onPick,icon:const Icon(Icons.folder_open_rounded,size:17),label:const Text('Choose Files')),
   if(files.isNotEmpty)...[const SizedBox(height:12),...files.take(3).map((f)=>Row(children:[Icon(Icons.check_circle,color:color,size:14),const SizedBox(width:5),Expanded(child:Text(f.name,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:9.5,color:AppColors.muted)))]))],
 ]));
}
