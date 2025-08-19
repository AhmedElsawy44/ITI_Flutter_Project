import 'package:iti_flutter_projec/core/constants/imports.dart';
import 'package:iti_flutter_projec/features/places/model/server.dart';
import 'package:iti_flutter_projec/widgets/show_snack_bar.dart';

class Login extends StatelessWidget {
  const Login({super.key});
  static const String id = 'login';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(firebaseAuth: FirebaseAuth.instance),
      child: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
            showSnackBar(context, state.errorMessage!);
          } else if (state.isSuccess) {
            Fluttertoast.showToast(
              msg: "Login successful",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.green,
              textColor: Colors.white,
              fontSize: 16.0,
            );
            Navigator.pushNamed(context, AppRoutes.home);
          }
        },
        builder: (context, state) {
          final bloc = BlocProvider.of<LoginBloc>(context);

          return ModalProgressHUD(
            inAsyncCall: state.isLoading,
            progressIndicator: const CircularProgressIndicator(),
            child: Scaffold(
              backgroundColor: AppColors.secondaryColor,
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 300,
                      decoration: const BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(35),
                              child: Image.asset(
                                'assets/images/profile-image.jpg',
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "chatapp",
                              style: TextStyle(
                                fontSize: 40,
                                color: Colors.white,
                                fontFamily: 'pacifico',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Form(
                        child: Column(
                          children: [
                            CustomTextField(
                              onchanged: (val) =>
                                  bloc.add(LoginEmailChanged(val)),
                              hintText: 'Email',
                            ),
                            const SizedBox(height: 10),
                            CustompasswordField(
                              obscureText: true,
                              onchanged: (val) =>
                                  bloc.add(LoginPasswordChanged(val)),
                              hintText: 'Password',
                            ),
                            const SizedBox(height: 20),
                            const SizedBox(height: 20),

                            const SizedBox(height: 20),
                            Custombuton(
                              text: 'Login',
                              onTap: () => bloc.add(LoginSubmitted()),
                            ),

                            const SizedBox(height: 10),
                            Divider(color: Colors.grey[400], thickness: 1),
                            const SizedBox(height: 10),
                            TextButton(
                              onPressed: state.isLoading
                                  ? null
                                  : () {
                                      context.read<LoginBloc>().add(
                                        LoginWithGoogle(),
                                      );
                                    },
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 32,
                                    child: Image.asset(
                                      'assets/images/google_logo.jpg',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    'Sign in with Google',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium!
                                        .copyWith(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("Don't have an account?"),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.signup,
                                    );
                                  },
                                  child: const Text(
                                    "Register",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            // في أي مكان تريد تنفيذ الرفع منه
                            ElevatedButton(
                              onPressed: () async {
                                await FirebaseUploader()
                                    .uploadHotelsToFirestore();
                              },
                              child: Text('رفع بيانات الفنادق'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
