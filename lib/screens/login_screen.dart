import '../utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:raj_auto/screens/edashboard.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

// lib/screens/login_screen.dart

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  int _step = 1;
  final _mobileCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _mobileCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  void _sendOtp() {
    if (_mobileCtrl.text.length == 10) {
      setState(() => _step = 2);
      _animCtrl.reset();
      _animCtrl.forward();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter valid 10-digit mobile number')));
    }
  }

  void _verify() {
    Get.to(() => Dashboard());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: Stack(
        children: [
          // BG decoration
          Positioned(
              top: -100,
              right: -80,
              child: Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.08)))),
          Positioned(
              bottom: -80,
              left: -60,
              child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.info.withOpacity(0.08)))),
          Positioned(
              top: size.height * 0.15,
              left: -40,
              child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withOpacity(0.05)))),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primaryDark
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight),
                          borderRadius: BorderRadius.circular(26),
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.primary.withOpacity(0.4),
                                blurRadius: 24,
                                offset: const Offset(0, 8))
                          ],
                        ),
                        child: const Icon(Icons.directions_car_rounded,
                            color: Colors.white, size: 46),
                      ),
                      const SizedBox(height: 20),
                      const Text('RAJ AUTO',
                          style: TextStyle(
                              color: AppColors.text,
                              fontWeight: FontWeight.w900,
                              fontSize: 30,
                              letterSpacing: 2)),
                      const Text('CONSULTANCY',
                          style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 4)),
                      const SizedBox(height: 8),
                      const Text('Management System',
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 13)),
                      const SizedBox(height: 48),

                      // Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: _step == 1 ? _buildStep1() : _buildStep2(),
                      ),

                      const SizedBox(height: 32),
                      const Text('Auto Consultancy Management System v2.0',
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 11)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Welcome Back 👋',
            style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w800,
                fontSize: 22)),
        const SizedBox(height: 4),
        const Text('Login with your mobile number',
            style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
        const SizedBox(height: 24),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('MOBILE NUMBER',
              style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8)),
          const SizedBox(height: 6),
          TextFormField(
            controller: _mobileCtrl,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10)
            ],
            style:  const TextStyle(color: AppColors.text, fontSize: 16),
            decoration: const InputDecoration(
              hintText: 'Enter 10-digit mobile',
              prefixIcon: Icon(Icons.phone_rounded,
                  color: AppColors.textMuted, size: 20),
            ),
          ),
        ]),
        const SizedBox(height: 20),
        SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
                onPressed: _sendOtp,
                child: const Text('Send OTP',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w700)))),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Enter OTP 🔑',
            style: TextStyle(
                color: AppColors.text,
                fontWeight: FontWeight.w800,
                fontSize: 22)),
        const SizedBox(height: 4),
        Text('Sent to +91 ${_mobileCtrl.text}',
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
        const SizedBox(height: 24),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('OTP',
              style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8)),
          const SizedBox(height: 6),
          TextFormField(
            controller: _otpCtrl,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6)
            ],
            style: const TextStyle(
                color: AppColors.text,
                fontSize: 22,
                letterSpacing: 8,
                fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
            decoration: const InputDecoration(hintText: '• • • • • •'),
          ),
        ]),
        const SizedBox(height: 20),
        SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
                onPressed: _verify,
                child: const Text('Verify & Login',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w700)))),
        const SizedBox(height: 12),
        SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textMuted,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              onPressed: () => setState(() => _step = 1),
              child: const Text('← Back'),
            )),
      ],
    );
  }
}
