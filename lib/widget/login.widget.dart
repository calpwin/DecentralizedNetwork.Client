import 'package:decentralized_network_client/widget/main.widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_login/flutter_login.dart';

const users = {'dribbble@gmail.com': '12345', 'hunter@gmail.com': 'hunter'};

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Duration get loginTime => const Duration(milliseconds: 2250);

  Future<String?> _authUser(LoginData data) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: data.name,
        password: data.password,
      );
      // User successfully signed in
      print('User signed in: ${credential.user!.uid}');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return 'User not found';
        print('No user found for that email.');
        // You can display a message to the user or navigate to a registration screen
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
        return 'Wrong passowrd';
        // You can display a message to the user about incorrect password
      } else {
        print('Firebase Auth Error: ${e.message}');
        return 'Bad authorization: ${e.message}';
        // Handle other potential FirebaseAuthExceptions
      }
    } catch (e) {
      print('General error during sign-in: $e');
      return 'Authorization error: $e';
      // Handle any other unexpected errors
    }

    return Future.value(null);

    // return Future.delayed(loginTime).then((_) {
    //   if (!users.containsKey(data.name)) {
    //     return 'User not exists';
    //   }
    //   if (users[data.name] != data.password) {
    //     return 'Password does not match';
    //   }
    //   return null;
    // });
  }

  Future<String?> _signupUser(SignupData data) {
    debugPrint('Signup Name: ${data.name}, Password: ${data.password}');
    return Future.delayed(loginTime).then((_) {
      return null;
    });
  }

  Future<String?> _recoverPassword(String name) {
    debugPrint('Name: $name');
    return Future.delayed(loginTime).then((_) {
      if (!users.containsKey(name)) {
        return 'User not exists';
      }
      return null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FlutterLogin(
      title: 'Leastin',
      logo: const AssetImage('assets/images/comp_icon.png'),
      onLogin: (data) async => await _authUser(data),
      onSignup: _signupUser,
      onSubmitAnimationCompleted: () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const MainWidget()),
        );
      },
      onRecoverPassword: _recoverPassword,
    );
  }
}
