import 'package:material_ui/material_ui.dart';
import 'package:book_swift/pages/onboarding_page.dart';
class SplashPage extends StatefulWidget{
  const SplashPage ({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}
class _SplashPageState extends State<SplashPage>{
  @override
  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 3),(){
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute( 
          builder:(context)=> const OnboardingPage(),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:Colors.white,
      body:Center(
        child:Column(
          mainAxisAlignment:MainAxisAlignment.center,
          children:[
            const Spacer(),
            Image.asset('assets/icons/big_paper_plane.png',
            width:90,
            height:90,
            fit:BoxFit.contain,
            ),
            const SizedBox(height:12),
            const Text(
              "BookSwift",
              style:TextStyle(
                fontSize:23,
                fontWeight:FontWeight.bold,
                color:Color(0xFF168269),
              ),
            ),
            const Spacer(),
            const CircularProgressIndicator( valueColor:AlwaysStoppedAnimation<Color>(Color(0xFF168263),
            ),
            strokeWidth:4,
            ),
          ],
        ),
      ),
    );
  }
}