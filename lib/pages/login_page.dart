import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  final _gap = const SizedBox(height: 20);

  // key
  final _globalKey = GlobalKey<FormState>();

  void login() {
    if (!_globalKey.currentState!.validate()) return;
    Navigator.pushReplacementNamed(context, '/dashboard');
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E9),
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: const Color(0xFF0E2B20),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _globalKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // green top part
              Container(
                color: const Color(0xFF0E2B20),
                padding: const EdgeInsets.fromLTRB(20, 12, 14, 18),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.maybePop(context),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white10,
                          ),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Evently',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 27,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'WELCOME BACK',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFD5A056),
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Log in to your\nevents',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 32,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // arch shaped photo
                        Container(
                          width: 125,
                          height: 180,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(64),
                            ),
                            image: DecorationImage(
                              image: AssetImage('assets/images/download.jpeg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // green behind the top of the card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF0E2B20), Color(0xFFF5F1E9)],
                    stops: [0.07, 0.07],
                  ),
                ),
                // white card
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    children: [
                      MyTextFormFieldWidget(
                        controller: emailController,
                        labelText: 'Email',
                        errorText: 'Please enter email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: passwordController,
                        labelText: 'Password',
                        errorText: 'Please enter password',
                        isObscure: hidePassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      _gap,
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(color: Color(0xFFC4683C)),
                        ),
                      ),
                      _gap,
                      MyButtonWidget(text: 'Log in', onPressed: login),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'New to Evently? ',
                      style: TextStyle(color: Colors.black54),
                    ),
                    Text(
                      'Create an account',
                      style: TextStyle(
                        color: Color(0xFF292524),
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}