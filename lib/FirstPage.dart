import 'dart:ui';

import 'package:against/Page2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';



class First extends StatefulWidget {
  const First({super.key});

  @override
  State<First> createState() => _FirstState();
}

class _FirstState extends State<First> {
   @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
    
            Image.asset('images/1.jpg', fit: BoxFit.cover),

  
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.6),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                  stops: const [0, 0.3, 0.7, 1],
                ),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(            children: [
                    const SizedBox(height: 20),


                  
                    const Text(
                      'تحدي المبادرة',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ).animate().fadeIn(duration: 800.ms),
                    const Text(
                      'WELCOME',
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: 6,
                        color: Colors.white70,
                      ),
                    ).animate().fadeIn(delay: 200.ms, duration: 800.ms),

                    const SizedBox(height: 28),

                    const Text(
                      'انطلق في تحدي',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 900.ms)
                        .slideX(begin: -0.3, end: 0),
                    const Text(
                      'المستقبل!',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFE8B84A),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 900.ms)
                        .slideX(begin: -0.3, end: 0),

                    const SizedBox(height: 12),
                    const Text(
                      'رحلة التطوير والنمو الشخصي\nتبدأ هنا. هل أنت مستعد؟',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.6,
                        color: Colors.white,
                      ),
                    ).animate().fadeIn(delay: 400.ms, duration: 900.ms),

                    const Spacer(),

                    
                    Container(
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1E4FA8), Color(0xFF3A8DDE)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3A8DDE).withValues(alpha: 0.7),
                            blurRadius: 25,
                       spreadRadius: 1,
                          )            ],
                        border: Border.all(color: Colors.lightBlueAccent),
             ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(40),
                          onTap: () {
                            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>Page2()));
           },
                          child: const Center(
                            child: Text(
                              'ابدأ التحدي الآن!',
                              style: TextStyle(
                    fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                        .animate(onPlay: (c) => c.repeat(reverse: true))
                        .shimmer(delay: 1500.ms, duration: 1800.ms),

                    const SizedBox(height: 18),
                    const Text(
                      'لديك حساب بالفعل؟',
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                    GestureDetector(
                      onTap: () {
                        
                      },
                      child: const Text(
                        'تسجيل الدخول',
                        style: TextStyle(
                          color: Color(0xFF4FA3E8),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }}