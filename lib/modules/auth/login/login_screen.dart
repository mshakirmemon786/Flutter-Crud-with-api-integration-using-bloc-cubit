import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_cubit.dart';
import 'login_state.dart';
import '../../../routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Builder(
        builder: (context) {
          return BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccess) {
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              } else if (state is LoginFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              bool isLoading = state is LoginLoading;

              return Scaffold(
                body: Stack(
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "LOGO",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF6A11CB),
                                ),
                              ),
                            ),
                          ),
                          const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: emailController,
                            decoration: const InputDecoration(
                              hintText: "Email",
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              hintText: "Password",
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      context.read<LoginCubit>().login(
                                            emailController.text,
                                            passwordController.text,
                                          );
                                    },
                              child: Text(isLoading ? "Loading..." : "Login"),
                            ),
                          ),
                          TextButton(
                            onPressed: isLoading
                                ? null
                                : () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.register,
                                    );
                                  },
                            child: const Text(
                              "Don't have an account? Register",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Optional: CircularProgressIndicator overlay
                    if (isLoading)
                      const Opacity(
                        opacity: 0.5,
                        child: ModalBarrier(
                          dismissible: false,
                          color: Colors.black,
                        ),
                      ),
                    if (isLoading)
                      const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
    // return BlocProvider(
    //   create: (_) => LoginCubit(),
    //   child: Builder(
    //     builder: (context) {
    //       return BlocListener<LoginCubit, LoginState>(
    //         listener: (context, state) {
    //           if (state is LoginSuccess) {
    //             Navigator.pushReplacementNamed(context, AppRoutes.home);
    //           } else if (state is LoginFailure) {
    //             ScaffoldMessenger.of(
    //               context,
    //             ).showSnackBar(SnackBar(content: Text(state.message)));
    //           }
    //         },
    //         child: Scaffold(
    //           body: Container(
    //             decoration: const BoxDecoration(
    //               gradient: LinearGradient(
    //                 colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
    //                 begin: Alignment.topLeft,
    //                 end: Alignment.bottomRight,
    //               ),
    //             ),
    //             padding: const EdgeInsets.symmetric(horizontal: 30),
    //             child: Column(
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: [
    //                 TextField(
    //                   controller: emailController,
    //                   decoration: const InputDecoration(
    //                     hintText: "Email",
    //                     filled: true,
    //                     fillColor: Colors.white,
    //                     border: OutlineInputBorder(
    //                       borderRadius: BorderRadius.all(Radius.circular(30)),
    //                     ),
    //                   ),
    //                 ),
    //                 const SizedBox(height: 20),
    //                 TextField(
    //                   controller: passwordController,
    //                   obscureText: true,
    //                   decoration: const InputDecoration(
    //                     hintText: "Password",
    //                     filled: true,
    //                     fillColor: Colors.white,
    //                     border: OutlineInputBorder(
    //                       borderRadius: BorderRadius.all(Radius.circular(30)),
    //                     ),
    //                   ),
    //                 ),

    //                 const SizedBox(height: 30),
    //                 SizedBox(
    //                   width: double.infinity,
    //                   height: 50,
    //                   child: ElevatedButton(
    //                     onPressed: () {
    //                       context.read<LoginCubit>().login(
    //                         emailController.text,
    //                         passwordController.text,
    //                       );
    //                     },
    //                     child: const Text("Login"),
    //                   ),
    //                 ),
    //                 TextButton(
    //                   onPressed: () {
    //                     Navigator.pushNamed(context, AppRoutes.register);
    //                   },
    //                   child: const Text(
    //                     "Don't have an account? Register",
    //                     style: TextStyle(color: Colors.white),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       );
    //     },
    //   ),
    // );
  }
}
