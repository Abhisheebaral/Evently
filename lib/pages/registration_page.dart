import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/my_button_widget.dart';
import '../widgets/my_textformfield_widget.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  // controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  bool agreed = false;
  String message = '';

  final _gap = const SizedBox(height: 20);

  // key
  final _globalKey = GlobalKey<FormState>();

  void register() {
    if (!_globalKey.currentState!.validate()) return;

    if (!agreed) {
      setState(() {
        message = 'Please agree to the terms';
      });
      return;
    }

    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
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
                                'JOIN EVENTLY',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFD5A056),
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Create your\naccount',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 32,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Save designs, plan with AI and book your event in minutes.',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        // arch shaped photo
                        Container(
                          width: 100,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(50),
                            ),
                            border: Border.all(color: const Color(0xFFD5A056)),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/onboard1.jpeg'),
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
                        controller: nameController,
                        labelText: 'Full name',
                        hintText: 'Sita Sharma',
                        errorText: 'Please enter your name',
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: phoneController,
                        labelText: 'Phone number',
                        hintText: '98XXXXXXXX',
                        errorText: 'Please enter phone number',
                        keyboardType: TextInputType.phone,
                        prefixIcon: const SizedBox(
                          width: 76,
                          child: Center(
                            child: Text(
                              '+977  |',
                              style: TextStyle(color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                      _gap,
                      MyTextFormFieldWidget(
                        controller: emailController,
                        labelText: 'Email',
                        hintText: 'you@example.com',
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
                      const SizedBox(height: 12),

                      // terms
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                agreed = !agreed;
                                message = '';
                              });
                            },
                            icon: Icon(
                              agreed
                                  ? Icons.check_circle
                                  : Icons.circle_outlined,
                              color: const Color(0xFF0E2B20),
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              "I agree to Evently's terms and to be contacted about my bookings.",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(message, style: const TextStyle(color: Colors.red)),
                      const SizedBox(height: 8),

                      // gold button
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFDAB06A), Color(0xFFC5833D)],
                          ),
                        ),
                        child: MyButtonWidget(
                          text: 'Create account',
                          color: Colors.transparent,
                          textColor: const Color(0xFF0E2B20),
                          onPressed: register,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.black54),
                    ),
                    Text(
                      'Log in',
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