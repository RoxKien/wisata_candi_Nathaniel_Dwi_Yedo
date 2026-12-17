import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  //  TODO: 1. Deklarasi Variabel
  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  String _errorText = '';

  bool _isSignedIn = false;

  bool _obscurePassword = true;

void _signIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String savedUsername = prefs.getString('username')?? '';
    String savedPassword = prefs.getString('password')?? '';
    String enteredUsername = _usernameController.text.trim();
    String enteredPassword = _passwordController.text.trim();

  if(enteredUsername.isEmpty || enteredPassword.isEmpty){
    setState(() {
      _errorText = 'Nama Pengguna dan Kata Sandi harus diisi';
    });
    return;
  }
  if(savedUsername.isEmpty || savedPassword.isEmpty){
    setState(() {
      _errorText = 'Pengguna belum terdaftar. Silakan daftar terlebih dahulu';
    });
    return;
  }

  if(enteredUsername == savedUsername && enteredPassword == savedPassword){
    setState(() {
      _errorText = '';
      _isSignedIn = true;
      prefs.setBool('isSignedIn', true);
    });
    // pemanggilan untuk menghapus semua halaman  dalam tumpukan navigasi
    WidgetsBinding.instance.addPostFrameCallback((_){
      Navigator.of(context).popUntil((route) => route.isFirst);
    });

    // sign in berhasil, navigasikan ke layar utama
    WidgetsBinding.instance.addPostFrameCallback((_){
      Navigator.pushReplacementNamed(context, '/');
    });
    } else {
      setState(() {
        _errorText = 'Nama Pengguna atau Kata Sandi Salah';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: 2. Pasang AppBar
      appBar: AppBar(title: Text('Sign In')),
      // TODO: 3. Pasang Body
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              child: Column(
                // TODO: 4. atur mainAxisAlignment dan crossAxisAlignment
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // TODO: 5. Pasang TextFormField Nama Pengguna
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Nama Pengguna',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  // Pemisah
                  SizedBox(height: 20),

                  // TODO: 6. Pasang TextFormField Password
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Kata Sandi',
                      errorText: _errorText.isNotEmpty ? _errorText : null,
                      border: OutlineInputBorder(),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    obscureText: _obscurePassword,
                  ),

                  SizedBox(height: 20),

                  // TODO: 7. Pasang Elevated Button Sign In
                  ElevatedButton(onPressed: () {
                    _signIn();
                  }, child: Text('Sign In')),

                  SizedBox(height: 10),

                  // TODO: 8. Pasang TextButton Sign Up
                  // TextButton(
                  //   onPressed: () {},
                  //   child: Text('Belum Punya Akun? Daftar di sini.'),
                  // ),
                  RichText(
                    text: TextSpan(
                      text: 'Belum Punya Akun? ',
                      style: TextStyle(fontSize: 16, color: Colors.deepPurple),
                      children: <TextSpan>[
                        TextSpan(
                          text: 'Daftar di Sini.',
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                            fontSize: 16,
                          ),
                          recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushNamed(context, '/signup');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
