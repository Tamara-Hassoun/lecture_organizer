import 'package:flutter/material.dart';
import '../models/lecture.dart';
import '../theme/app_theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  final ValueChanged<Lecture> onOpen;
  const DashboardScreen({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return _Frame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TopBar(title: 'Welcome back, Tamara 👋', subtitle: 'Turn your lectures into organized study material.',),
          const SizedBox(height: 27),
          LayoutBuilder(builder: (_, c) {
            final cards = [
              const StatCard(label:'Lectures', value:'42', hint:'This semester', icon:Icons.menu_book_rounded, colors:[AppColors.purple,AppColors.purple2]),
              const StatCard(label:'Study Hours', value:'118h', hint:'Total recorded time', icon:Icons.access_time_rounded, colors:[AppColors.cyan,Color(0xFF4B8DFF)]),
              const StatCard(label:'AI Summaries', value:'36', hint:'Generated automatically', icon:Icons.auto_awesome_rounded, colors:[AppColors.pink,AppColors.purple]),
              const StatCard(label:'Files', value:'128', hint:'Across all lectures', icon:Icons.folder_rounded, colors:[AppColors.green,AppColors.cyan]),
            ];
            return GridView.count(crossAxisCount: c.maxWidth > 1000 ? 4 : 2, shrinkWrap:true, physics:const NeverScrollableScrollPhysics(), crossAxisSpacing:14, mainAxisSpacing:14, childAspectRatio:1.55, children:cards);
          }),
          const SizedBox(height: 24),
          LayoutBuilder(builder: (_, c) {
            final recent = _recent(context);
            final activity = _activity();
            if (c.maxWidth < 900) return Column(children:[recent,const SizedBox(height:18),activity]);
            return Row(crossAxisAlignment:CrossAxisAlignment.start, children:[Expanded(flex:3,child:recent),const SizedBox(width:18),Expanded(flex:2,child:activity)]);
          }),
        ],
      ),
    );
  }

  Widget _recent(BuildContext context) {
    return AppCard(
      child: Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(children:[const Expanded(child:Text('Recent Lectures',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800))),TextButton(onPressed:(){},child:const Text('View all'))]),
        const SizedBox(height:8),
        ...MockData.lectures.map((l)=>InkWell(
          onTap:()=>onOpen(l),
          borderRadius:BorderRadius.circular(15),
          child:Container(
            padding:const EdgeInsets.all(12), margin:const EdgeInsets.only(bottom:8),
            decoration:BoxDecoration(color:AppColors.surface2,borderRadius:BorderRadius.circular(15)),
            child:Row(children:[
              Container(width:46,height:46,decoration:BoxDecoration(borderRadius:BorderRadius.circular(13),gradient:const LinearGradient(colors:[AppColors.purple,Color(0xFF44218F)])),child:const Icon(Icons.picture_as_pdf_rounded,size:21)),
              const SizedBox(width:12),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Text(l.title,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:12.5)),
                const SizedBox(height:4),
                Text('${l.course} • ${l.date}',style:const TextStyle(color:AppColors.muted,fontSize:10.5)),
              ])),
              _Status(l.status),
              const SizedBox(width:8),
              const Icon(Icons.chevron_right_rounded,color:AppColors.muted),
            ]),
          ),
        )),
      ]),
    );
  }

  Widget _activity()=>AppCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('AI Processing',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800)),
    const SizedBox(height:17),
    _progress('Neural Networks',.82,'Generating final PDF'),
    _progress('Process Management',.54,'Semantic matching'),
    _progress('Binary Trees',1,'Ready to download'),
    const SizedBox(height:9),
    Container(padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:AppColors.surface2,borderRadius:BorderRadius.circular(14)),child:const Row(children:[Icon(Icons.auto_awesome,color:AppColors.purple2,size:18),SizedBox(width:9),Expanded(child:Text('The AI groups audio, whiteboard and file content by semantic similarity.',style:TextStyle(fontSize:10.5,color:AppColors.muted,height:1.45)))])),
  ]));

  Widget _progress(String title,double value,String status)=>Padding(
    padding:const EdgeInsets.only(bottom:17),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Row(children:[Expanded(child:Text(title,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:12))),Text('${(value*100).round()}%',style:const TextStyle(color:AppColors.muted,fontSize:10))]),
      const SizedBox(height:8),
      ClipRRect(borderRadius:BorderRadius.circular(20),child:LinearProgressIndicator(value:value,minHeight:6,backgroundColor:const Color(0xFF202943),color:value==1?AppColors.green:AppColors.purple2)),
      const SizedBox(height:5),Text(status,style:const TextStyle(color:AppColors.muted,fontSize:9.5)),
    ]),
  );
}

class _Status extends StatelessWidget {
  final String value; const _Status(this.value);
  @override Widget build(BuildContext context){
    final ready=value=='Ready';
    return Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:5),decoration:BoxDecoration(color:(ready?AppColors.green:AppColors.orange).withOpacity(.10),borderRadius:BorderRadius.circular(20),border:Border.all(color:(ready?AppColors.green:AppColors.orange).withOpacity(.22))),child:Text(value,style:TextStyle(color:ready?AppColors.green:AppColors.orange,fontSize:9,fontWeight:FontWeight.w700)));
  }
}

class _Frame extends StatelessWidget {
  final Widget child; const _Frame({required this.child});
  @override Widget build(BuildContext context)=>Stack(children:[
    Positioned(top:-100,left:80,child:IgnorePointer(child:Container(width:500,height:300,decoration:BoxDecoration(gradient:RadialGradient(colors:[AppColors.purple.withOpacity(.14),Colors.transparent]))))),
    SafeArea(child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(34,28,34,38),child:child)),
  ]);
}
