import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hovering/hovering.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController scrollController = ScrollController();
  final homekey= GlobalKey();
  final featurekey= GlobalKey();
  final templatekey= GlobalKey();
 void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }
   final PageController _controller = PageController();
  int currentPage = 0;

  final List slides = [
    {
      'title': 'Modern Pro',
      'subtitle': 'Professional portfolio template',
      'color':Color(0xffFF6200),

    },
    {
      'title': 'Creative', 
      'subtitle': 'Professional portfolio template',
      'color':Color(0xff2F3B4C),

    },
    {
      'title': 'Minimal',
      'subtitle': 'Professional portfolio template',
      'color':Color(0xff6A11CB),

    },
     {
      'title': 'Bold',
      'subtitle': 'Professional portfolio template',
      'color':Color(0xffFF831A),

    }, 
  ];

  void nextPage() {
    if (currentPage < slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  void prevPage() {
    if (currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }
Widget _circle(Color color) => Container(
      height: 18.h,
      width: 18.h,
      decoration:
          BoxDecoration(shape: BoxShape.circle, color: color),
    );

Widget _greyBar(double width, double height) => Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: const Color(0xffE5E7EB),
        borderRadius: const BorderRadius.all(Radius.circular(5)),
      ),
    );

Widget _colorBox(Color color, double width, double height) => Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.all(Radius.circular(5)),
      ),
    );
 
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            child: size.width >= 668
    ? Padding(
        padding: EdgeInsets.only(
            left: 35.w, right: 35.w, top: 20.h, bottom: 20.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 80.h,
              width: 80.w,
              child: Image.asset("assets/logo.png"),
            ),
            Container(
              width: size.width * 0.40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  
                  HoverWidget(
                    hoverChild: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: (){
                          scrollToSection(homekey);
                        },
                        splashColor:Colors.transparent,
                        highlightColor: Colors.transparent,
                        splashFactory: NoSplash.splashFactory,
                        hoverColor: Colors.transparent,
                        
                        
                        child: Text(
                          "Home",
                          style: TextStyle(
                            fontSize: 22.sp,
                            color: Color.fromARGB(255, 255, 110, 65),
                          ),
                        ),
                      ),
                    ),
                    onHover: (event) {},
                    
                    child: Text(
                      "Home",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color(0xff111827),
                      ),
                    ),
                  ),
                  HoverWidget(
                    hoverChild: InkWell(
                      onTap: (){
                        scrollToSection(featurekey);
                      },
                      hoverColor: Colors.transparent,
                      splashColor:Colors.transparent,
                        highlightColor: Colors.transparent,
                      child: Text(
                        "Features",
                        style: TextStyle(
                          fontSize: 22.sp,
                          color: Color.fromARGB(255, 255, 110, 65),
                        ),
                      ),
                    ),
                    onHover: (event) {},
                    child: Text(
                      "Features",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color(0xff111827),
                      ),
                    ),
                  ),
                  HoverWidget(
                    hoverChild: InkWell(
                      onTap: (){
                        scrollToSection(templatekey);
                      },
                      hoverColor: Colors.transparent,
                      splashColor:Colors.transparent,
                        highlightColor: Colors.transparent,
                      child: Text(
                        "Templates",
                        style: TextStyle(
                          fontSize: 22.sp,
                          color: Color.fromARGB(255, 255, 110, 65),
                        ),
                      ),
                    ),
                    onHover: (event) {},
                    child: Text(
                      "Templates",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color(0xff111827),
                      ),
                    ),
                  ),
                  HoverWidget(
                    hoverChild: Text(
                      "Pricing",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color.fromARGB(255, 255, 110, 65),
                      ),
                    ),
                    onHover: (event) {},
                    child: Text(
                      "Pricing",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color(0xff111827),
                      ),
                    ),
                  ),
                  HoverWidget(
                    hoverChild: Text(
                      "Contact",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color.fromARGB(255, 255, 110, 65),
                      ),
                    ),
                    child: Text(
                      "Contact",
                      style: TextStyle(
                        fontSize: 22.sp,
                        color: Color(0xff111827),
                      ),
                    ),
                    onHover: (event) {},
                  ),
                ],
              ),
            ),
            Container(
              width: size.width * 0.16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
    Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: () {},
        hoverColor: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 80.h,
          width: 130.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              "Login",
              style: TextStyle(
                fontSize: 22.sp,
                color: Color(0xff111827),
              ),
            ),
          ),
        ),
      ),
    ),
    SizedBox(width: 15.w),
    
    // Sign Up Button
    Material(
      color: Color(0xffFF6500),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: () {},
        hoverColor: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 80.h,
          width: 130.w,
          child: Center(
            child: Text(
              "Sign Up",
              style: TextStyle(
                fontSize: 22.sp,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    ),




                  
                
                ],
              ),
            ),
          ],
        ),
      )
    : 

         
     Padding(
  padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 10.h),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // Logo
      SizedBox(
        height: 50.h,
        width: 50.w,
        child: Image.asset("assets/logo.png"),
      ),

      // Login & Sign Up Buttons
      Row(
        children: [
          // Login Button
          InkWell(
            onTap: () {},
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.white,
               
              ),
              child: Text(
                "Login",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff111827),
                ),
              ),
            ),
          ),
          SizedBox(width: 15.w),

          InkWell(
            onTap: () {},
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: Color(0xffFF6500),
                
              ),
              child: Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  ),
)


         
          ),
    Expanded(
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
size.width >= 1020 
? Container(
    key: homekey,
    height: 1350.h,
    color: Color(0xffF9FAFB),
    child: Padding(
      padding: EdgeInsets.only(left: 35.w, right: 35.w, top: 85.h, bottom: 85.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 800.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Build your CV.",style: TextStyle(fontSize: 92.sp,height: 1.8.h),),
                Text("Showcase your skills online. ",style: TextStyle(fontSize: 92.sp,color: Color(0xffFF6500),height: 1.8.h),),
                SizedBox(height: 40.h,),
                Text("Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",style: TextStyle(fontSize: 32.sp,color: Color(0xff4A5565)),)
                ,Padding(
                  padding: EdgeInsets.only(top:50.h),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {},
                        hoverColor: Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
                          decoration: BoxDecoration(
                            color: Color(0xffFF6500),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "Build Your CV",
                            style: TextStyle(
                              fontSize: 22.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 40.w,),
                      InkWell(
                        onTap: () {},
                        hoverColor: Color(0xffFF6500).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Color(0xffFF6500)
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "Upload Resume",
                            style: TextStyle(
                              fontSize: 22.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                   
                    ],
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left:0),
            child: Container(
              width: 850.w,
              height: 950.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(30)),
                color: Color(0xffFFEED6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 8,
                    blurRadius: 20,
                    offset: const Offset(0, 6), 
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(60.h),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 8,
                        offset: const Offset(0, 6), 
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                          color: Color(0xff1E2939),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left:20.w,right: 20.w),
                              child: Container(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Container(
                                      height: 22.h,
                                      width: 22.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.red
                                      ),
                                    ),
                                    SizedBox(width: 10.w,),
                                    Container(
                                      height: 22.h,
                                      width: 22.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xffF0B100)
                                      ),
                                    ), 
                                    SizedBox(width: 10.w,),
                                    Container(
                                      height: 22.h,
                                      width: 22.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xff00C951)
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              width:580.w,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("myportfolio.showskill.com",style: TextStyle(color: Colors.white.withOpacity(0.5),fontSize: 18.sp),),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 530.h,
                        width: double.infinity,
                        child: Image.asset("myportfolio.jpeg",fit: BoxFit.cover,),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top:40.h,left: 40.w),
                            child: Container(
                              height: 28.h,
                              width: 460.w,
                              decoration: BoxDecoration(
                                color: Color(0xffE5E7EB),
                                borderRadius: BorderRadius.all(Radius.circular(5))
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top:25.h,left: 40.w),
                            child: Container(
                              height: 28.h,
                              width: 330.w,
                              decoration: BoxDecoration(
                                color: Color(0xffE5E7EB),
                                borderRadius: BorderRadius.all(Radius.circular(5))
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top:25.h,left: 40.w),
                            child: Row(
                              children: [
                                Container(
                                  height: 60.h,
                                  width: 120.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    color: Color(0xffFF6500),
                                  ),
                                ),
                                SizedBox(width: 10.w,),
                                Container(
                                  height: 60.h,
                                  width: 120.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(5)),
                                    color: Color(0xffE5E7EB),
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  )
// Mobile Version

: Container(
  width: double.infinity,
  color: const Color(0xffF9FAFB),
  padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 60.h),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // ==== Text Section ====
      Text(
        "Build your CV.",
        style: TextStyle(
          fontSize: 92.sp,
          height: 1.0,
        ),
      ),
      Text(
        "Showcase your skills online.",
        style: TextStyle(
          fontSize: 92.sp,
          color: const Color(0xffFF6500),
          height: 1.0,
        ),
      ),
      SizedBox(height: 25.h),
      Padding(
        padding: EdgeInsets.only(right: 20.w),
        child: Text(
          "Upload or create your CV and turn it into a personal website instantly. Stand out from the crowd with a professional online presence.",
          style: TextStyle(
            fontSize: 32.sp,
            color: const Color(0xff4A5565),
            height: 1.4,
          ),
        ),
      ),
      SizedBox(height: 40.h),

      // ==== Buttons ====
      Wrap(
    spacing: 20.w,
    runSpacing: 20.h,
    children: [
      InkWell(
        onTap: () {},
        hoverColor: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: const Color(0xffFF6500),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "Build Your CV",
            style: TextStyle(
              fontSize: 22.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
      InkWell(
        onTap: () {},
        hoverColor: const Color(0xffFF6500).withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xffFF6500)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            "Upload Resume",
            style: TextStyle(
              fontSize: 22.sp,
              color: Colors.black,
            ),
          ),
        ),
      ),
    ],
  ),
      SizedBox(height: 60.h),

      // ==== Portfolio Card ====
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: const Color(0xffFFEED6),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 8,
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(30.h),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  const BorderRadius.all(Radius.circular(10)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 8,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ==== Top Bar ====
                Container(
                  height: 40.h,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: Color(0xff1E2939),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          children: [
                            _circle(Colors.red),
                            SizedBox(width: 8.w),
                            _circle(const Color(0xffF0B100)),
                            SizedBox(width: 8.w),
                            _circle(const Color(0xff00C951)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "myportfolio.showskill.com",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.5),
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ==== Image ====
                SizedBox(
                  height: 350.h,
                  width: double.infinity,
                  child: Image.asset(
                    "myportfolio.jpeg",
                    fit: BoxFit.cover,
                  ),
                ),

                // ==== Bottom Bars ====
                Padding(
                  padding: EdgeInsets.only(top: 30.h, left: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _greyBar(880.w, 20.h),
                      SizedBox(height: 15.h),
                      _greyBar(330.w, 20.h),
                      SizedBox(height: 25.h),
                      Row(
                        children: [
                          _colorBox(const Color(0xffFF6500), 220.w, 60.h),
                          SizedBox(width: 20.w),
                          _colorBox(const Color(0xffE5E7EB), 220.w, 60.h),
                          
                        ],
                        
                      ),
                      SizedBox(height: 25.h),

                    ],
                  ),
                ),
              
              ],
            ),
          ),
        ),
      ),
    ],
  ),
),



Padding(
  padding: EdgeInsets.only(top: 160.h, bottom: 160.h),
  child: Container(
    key: featurekey,
    height: 900.h,
    child: Column(
      children: [
        Text(
          "How It Works",
          style: TextStyle(fontSize: 52.sp, height: 3.h),
        ),
        Text(
          "Three simple steps to your professional website",
          style: TextStyle(fontSize: 32.sp, color: Color(0xff4A5565)),
        ),
        SizedBox(height: size.height * 0.10),
      size.width>=720? Padding(
  padding: EdgeInsets.only(
    left: size.width * 0.02,
    right: size.width * 0.02,
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // STEP 1: Upload or Create
      HoverWidget(
        hoverChild: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height:60,
                  width: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.upload, color: Colors.white, size: 40.sp),
                ),
                Text("Upload or Create",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Upload your existing CV or build one from scratch with our intuitive editor.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.upload, color: Colors.white, size: 40.sp),
                ),
                Text("Upload or Create",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Upload your existing CV or build one from scratch with our intuitive editor.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // STEP 2: Choose Template
      HoverWidget(
        hoverChild: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child:
                      Icon(Icons.design_services, color: Colors.white, size: 40.sp),
                ),
                Text("Choose Template",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Select from professionally designed templates that showcase your skills perfectly.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child:
                      Icon(Icons.design_services, color: Colors.white, size: 40.sp),
                ),
                Text("Choose Template",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Select from professionally designed templates that showcase your skills perfectly.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // STEP 3: Publish Website
      HoverWidget(
        hoverChild: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width:60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.public, color: Colors.white, size: 40.sp),
                ),
                Text("Publish Website",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Transform your CV into a stunning personal website with one click.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 550.h,
          width: 450.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(60.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.public, color: Colors.white, size: 40.sp),
                ),
                Text("Publish Website",
                    style: TextStyle(fontSize: 32.sp, height: 3.h)),
                Center(
                  child: Text(
                    "Transform your CV into a stunning personal website with one click.",
                    style: TextStyle(fontSize: 22.sp, height: 3.h),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  ),
)
:
Padding(
  padding: EdgeInsets.only(
    left: size.width * 0.02,
    right: size.width * 0.02,
  ),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // STEP 1: Upload or Create
      HoverWidget(
        hoverChild: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.upload, color: Colors.white, size: 60.sp),
                ),
                Text("Upload or Create",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Upload your existing CV or build one from scratch with our intuitive editor.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.upload, color: Colors.white, size: 60.sp),
                ),
                Text("Upload or Create",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Upload your existing CV or build one from scratch with our intuitive editor.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      SizedBox(height: 20.h),

      // STEP 2: Choose Template
      HoverWidget(
        hoverChild: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.design_services, color: Colors.white, size: 60.sp),
                ),
                Text("Choose Template",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Select from professionally designed templates that showcase your skills perfectly.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.design_services, color: Colors.white, size: 60.sp),
                ),
                Text("Choose Template",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Select from professionally designed templates that showcase your skills perfectly.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      SizedBox(height: 20.h),

      // STEP 3: Publish Website
      HoverWidget(
        hoverChild: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Color(0xffF9FAFB)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(0, 9),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.public, color: Colors.white, size: 60.sp),
                ),
                Text("Publish Website",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Transform your CV into a stunning personal website with one click.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
        onHover: (event) {},
        child: Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25.r)),
                    color: Color(0xffFF5F00),
                  ),
                  child: Icon(Icons.public, color: Colors.white, size: 60.sp),
                ),
                Text("Publish Website",
                    style: TextStyle(fontSize: 32.sp)),
                Center(
                  child: Text(
                    "Transform your CV into a stunning personal website with one click.",
                    style: TextStyle(fontSize: 22.sp),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  ),
),
   
    ],
    ),
  ),
),






    Container(
  width: double.infinity,
  color: const Color(0xffF9FAFB), 
  padding: EdgeInsets.symmetric(vertical: 150.h), 
  child: Column(
    children: [
        Text(
          "Beautiful Templates",
          style: TextStyle(fontSize: 52.sp, height: 3.h),
        ),
        Text(
          "Choose from our collection of professionally designed templates",
          style: TextStyle(fontSize: 32.sp, color: Color(0xff4A5565)),
        ),
        SizedBox(height: size.height * 0.10),
      Center(
        child: Container(
          key: templatekey,
          width: 1550.w,
          height: 780.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // PageView (Slides)
              PageView.builder(
                controller: _controller,
                onPageChanged: (page) {
                  setState(() {
                    currentPage = page;
                  });
                },
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Container(
                    margin:EdgeInsets.all(75.h),
                    decoration: BoxDecoration(
                      color: slide['color'],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            slide['title']!,
                            style:TextStyle(
                              color: Colors.white,
                              fontSize: 50.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                         SizedBox(height: size.height*0.015),
                          Text(
                            slide['subtitle']!,
                            style:TextStyle(
                              color: Colors.white,
                              fontSize: 28.sp,
                            ),
                          ),
                           SizedBox(height: size.height*0.042),
                          // Decorative bars
                          Column(
                            children: [
                              _buildBar(width:420.w),
                               SizedBox(height:size.height*0.018),
                              _buildBar(width: 320.w),
                              SizedBox(height: size.height*0.018),
                              _buildBar(width: 380.w),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      
              // Left Arrow
              Positioned(
                
                left: -20,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: prevPage,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chevron_left,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
      
              // Right Arrow
              Positioned(
                right: -20,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: nextPage,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.chevron_right,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
      
              // Page Indicators
             
            ],
          ),
        ),
      ),
      SizedBox(height: 50.h,),
       Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(slides.length, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: currentPage == index ? 24 : 8,
                      height: 16.h,
                      decoration: BoxDecoration(
                        color: currentPage == index
                    ? Color(0xffFF5F00)
                          
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
      SizedBox(height: 80.h,),

              Container(
                height: size.width>=430?80.h:50.h,
                width: size.width>=430?250.w:350.w,
                decoration: BoxDecoration(
                  border: Border.all(
           color: Colors.grey.shade200,
                   
                    
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  color: Colors.white
                ),
                child: Center(child: Text("View All Templates",style: TextStyle(fontSize: 22.sp),)),

              ),
           
    ],
  ),
),
      // review section

          Container(
  height:size.width>=780? 1060.h:1350.h,
  decoration: BoxDecoration(
    color: Colors.white,
  ),
  child: Padding(
    padding: EdgeInsets.only(bottom: 150.h, top: 150.h),
    child: Column(
      children: [
        Text(
          "What Our Users Say", 
          style: TextStyle(fontSize: 52.sp, height: 3.h),
        ),
        Text(
          "Join thousands of professionals who trust Showskill",
          style: TextStyle(fontSize: 32.sp),
        ),
        SizedBox(height: size.height * 0.10),

        size.width>=780?Padding(
          padding: EdgeInsets.only(left: 35.h, right: 35.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // First Review Box (Your original styling)
              Container(
                height: 450.h,
                width: 470.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade200
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30, 
                            backgroundImage: AssetImage("assets/review1.jpeg"),
                          ),
                          SizedBox(width: 30.w),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sarah Johnson",
                                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Product Designer",
                                style: TextStyle(fontSize: 22.sp),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '"Showskill helped me create a professional portfolio website in minutes. I got 3 interview calls in the first week!"',
                        style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),

              // Second Review Box (Updated to match first box)
              Container(
                height: 450.h,
                width: 470.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade200
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 30, 
                            backgroundImage: AssetImage("assets/review2.jpeg"),
                          ),
                          SizedBox(width: 30.w),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Michael Chen",
                                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Software Engineer",
                                style: TextStyle(fontSize: 22.sp),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '"The templates are amazing and the CV builder is so intuitive. This is exactly what I needed to stand out"',
                        style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),

              // Third Review Box (Updated to match first box)
              Container(
                height: 450.h,
                width: 470.w,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade200
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: Padding(
                  padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 60.r, 
                            backgroundImage: AssetImage("assets/review3.jpeg"),
                          ),
                          SizedBox(width: 30.w),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Emma Rodriguez",
                                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Marketing Manager",
                                style: TextStyle(fontSize: 22.sp),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '"I love how easy it is to update my website. Showskill has become an essential tool for my career."',
                        style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ):
        
       Padding(
  padding: EdgeInsets.only(left: 35.h, right: 35.h),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // First Review Box
      Container(
        height: 250.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade200
          ),
          borderRadius: BorderRadius.all(Radius.circular(10))
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 60.r, 
                    backgroundImage: AssetImage("assets/review1.jpeg"),
                  ),
                  SizedBox(width: 30.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sarah Johnson",
                        style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Product Designer",
                        style: TextStyle(fontSize: 22.sp),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '"Showskill helped me create a professional portfolio website in minutes. I got 3 interview calls in the first week!"',
                style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),

      SizedBox(height: 40.h),

      // Second Review Box (Updated to match first box)
      Container(
        height: 250.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade200
          ),
          borderRadius: BorderRadius.all(Radius.circular(10))
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 60.r, 
                    backgroundImage: AssetImage("assets/review2.jpeg"),
                  ),
                  SizedBox(width: 30.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Michael Chen",
                        style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Software Engineer",
                        style: TextStyle(fontSize: 22.sp),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '"The templates are amazing and the CV builder is so intuitive. This is exactly what I needed to stand out"',
                style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),

      SizedBox(height: 40.h),

      // Third Review Box (Updated to match first box)
      Container(
        height: 250.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade200
          ),
          borderRadius: BorderRadius.all(Radius.circular(10))
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 50.h, bottom: 50.h, left: 50.w, right: 50.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 60.r, 
                    backgroundImage: AssetImage("assets/review3.jpeg"),
                  ),
                  SizedBox(width: 30.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Emma Rodriguez",
                        style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Marketing Manager",
                        style: TextStyle(fontSize: 22.sp),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '"I love how easy it is to update my website. Showskill has become an essential tool for my career."',
                style: TextStyle(fontSize: 22.sp, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
),
    
      ],
    ),
  ),
),

         size.width>=720? Container(
  height: 580.h,
  decoration: BoxDecoration(
    color: Color(0xff0A1628)
  ),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h), 
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w), 
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 400.w,
                height: 150,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset("assets/logo.png", height: 50, width: 50),
                    SizedBox(height: 20),
                    Text(
                      "Build your CV. Showcase your skills online.",
                      style: TextStyle(color:  Color(0xffD1D5DC),fontSize: 22.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 20,),
              Container(
                width: 1200.w,
                child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                     Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Quick Links", style: TextStyle(color: Colors.white, fontSize: 24.sp, height: 2)),
                  SizedBox(height: 10),
                  Text("Features", style: TextStyle(color: Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Templates", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Pricing", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Get Started", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Support", style: TextStyle(color: Colors.white, height: 2,fontSize: 24.sp)),
                  SizedBox(height: 10),
                  Text("Help Center", style: TextStyle(color: Color(0xffD1D5DC) ,fontSize: 20.sp, height: 2)),
                  Text("Contact Us", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 20.sp, height: 2)),
                  Text("Privacy Policy", style: TextStyle(color:  Color(0xffD1D5DC),fontSize: 20.sp, height: 2)),
                  Text("Terms of Service", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 20.sp, height: 2)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Contact", style: TextStyle(color: Colors.white, height: 2, fontSize: 32.sp, fontWeight: FontWeight.w500)),
                  SizedBox(height: 10),
                  Text("support@showskill.com", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 20.sp, height: 2)),
                  Text("+1 (555) 123-4567", style: TextStyle(color: Color(0xffD1D5DC), fontSize: 20.sp,height: 2)),
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: FaIcon(FontAwesomeIcons.facebook, color: Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                      IconButton(

                        icon:  FaIcon(FontAwesomeIcons.twitter, color:Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                       IconButton(
                        icon: FaIcon(FontAwesomeIcons.linkedin, color: Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: FaIcon(FontAwesomeIcons.instagram, color:Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                     
                    ],
                  )
                ],
              ),
           

                  ],
                ),
              ),
              SizedBox(width: 140.w,),
             
            ],
          ),
        ),
      ),
      
      // Bottom section
      Column(
        children: [
          Padding(
            padding:  EdgeInsets.only(left: 35.w,right:35.w),
            child: Divider(color:  Color(0xffD1D5DC),thickness: 0.3,),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 50.h), 
            child: Text(
              "© 2025 Showskill. All rights reserved.",
              style: TextStyle(color: Color(0xffD1D5DC),  fontSize: 22.sp, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    ],
  ),
)  
         :
          Container(
  height: 1100.h,
  decoration: BoxDecoration(
    color: Color(0xff0A1628)
  ),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      Padding(
        padding: EdgeInsets.symmetric(vertical: 60.h), 
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 35.w), 
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset("assets/logo.png", height: 50, width: 50),
                        SizedBox(height: 40.h),
                        Text(
                          "Build your CV. Showcase your skills online.",
                          style: TextStyle(color:  Color(0xffD1D5DC),fontSize: 22.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60.h,),
              Container(

                child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                     Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Quick Links", style: TextStyle(color: Colors.white, fontSize: 24.sp, height: 2)),
                  SizedBox(height: 20.h),
                  Text("Features", style: TextStyle(color: Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Templates", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Pricing", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                  Text("Get Started", style: TextStyle(color:  Color(0xffD1D5DC), height: 2, fontSize: 20.sp)),
                ],
              ),
                  SizedBox(height: 40.h),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Support", style: TextStyle(color: Colors.white, height: 2,fontSize: 24.sp)),
                  SizedBox(height: 20.h),
                    
                  Text("Help Center", style: TextStyle(color: Color(0xffD1D5DC) ,fontSize: 24.sp, height: 2)),
                  Text("Contact Us", style: TextStyle(color: Color(0xffD1D5DC), fontSize: 24.sp,height: 2)),
                  Text("Privacy Policy", style: TextStyle(color:  Color(0xffD1D5DC), fontSize: 24.sp,height: 2)),
                  Text("Terms of Service", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 24.sp, height: 2)),
                ],
              ),
                  SizedBox(height: 40.h),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Contact", style: TextStyle(color: Colors.white, height: 2, fontSize: 32.sp, fontWeight: FontWeight.w500)),
                  SizedBox(height: 10),
                  Text("support@showskill.com", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 24.sp, height: 2)),
                  Text("+1 (555) 123-4567", style: TextStyle(color: Color(0xffD1D5DC),fontSize: 24.sp, height: 2)),
                  SizedBox(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints(),
                        icon: FaIcon(FontAwesomeIcons.facebook, color: Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                      IconButton(
                         padding: EdgeInsets.only(left: 40.w,right: 40.w),
                        constraints: BoxConstraints(),

                        icon:  FaIcon(FontAwesomeIcons.twitter, color:Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                       IconButton(
                            padding: EdgeInsets.only(right: 40.w),
                        constraints: BoxConstraints(),
                        icon: FaIcon(FontAwesomeIcons.linkedin, color: Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                      IconButton(
                            padding: EdgeInsets.zero,

                        constraints: BoxConstraints(),
                        
                        icon: FaIcon(FontAwesomeIcons.instagram, color:Color(0xffD1D5DC),size: 40.r,),
                        onPressed: () {},
                      ),
                     
                    ],
                  )
                ],
              ),
           

                  ],
                ),
              ),

             
            ],
          ),
        ),
      ),
      
      // Bottom section
      Column(
        children: [
          Padding(
            padding:  EdgeInsets.only(left: 35.w,right:35.w),
            child: Divider(color:  Color(0xffD1D5DC),thickness: 0.3,),
          ),
          Padding(
            padding: EdgeInsets.only(top: 50.h,bottom:60.h), 
            child: Text(
              "© 2025 Showskill. All rights reserved.",
              style: TextStyle(color: Color(0xffD1D5DC),  fontSize: 22.sp, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    ],
  ),
),  
         
         
         
          ],
        ),
      ),
    )
        ],
      ),
    );
  }
  
Widget _buildBar({required double width}) {
    return Container(
      height: 22.h,
      
      width: width,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}



