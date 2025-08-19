import 'package:iti_flutter_projec/core/constants/imports.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
  static const String id = 'Register';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondaryColor,
      body: BlocProvider(
        create: (_) => RegisterBloc(),
        child: BlocConsumer<RegisterBloc, RegisterState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              Fluttertoast.showToast(
                msg: state.errorMessage!,
                toastLength: Toast.LENGTH_LONG,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.red,
                textColor: Colors.white,
                fontSize: 16.0,
              );
            } else if (state.isSuccess) {
              Fluttertoast.showToast(
                msg: "Register Successfully",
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
            final bloc = context.read<RegisterBloc>();

            return ModalProgressHUD(
              inAsyncCall: state.isLoading,
              progressIndicator: const CircularProgressIndicator(),
              child: CustomScrollView(
                slivers: [
                  /// Header Sliver
                  SliverAppBar(
                    expandedHeight: 250,
                    pinned: true,
                    backgroundColor: AppColors.primaryColor,
                    flexibleSpace: FlexibleSpaceBar(
                      centerTitle: true,
                      title: const Text(
                        "chatapp",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'pacifico',
                          color: Colors.white,
                        ),
                      ),
                      background: Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(35),
                          child: Image.asset(
                            'assets/images/profile-image.jpg',
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// Form Sliver
                  SliverPadding(
                    padding: const EdgeInsets.all(18.0),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        CustomTextField(
                          onchanged: (val) =>
                              bloc.add(RegisterEmailChanged(val)),
                          hintText: 'Email',
                        ),
                        const SizedBox(height: 10),
                        CustomTextField(
                          onchanged: (val) => bloc.add(FirstNameChanged(val)),
                          hintText: 'First Name',
                        ),
                        const SizedBox(height: 10),
                        CustomTextField(
                          onchanged: (val) => bloc.add(LastNameChanged(val)),
                          hintText: 'Last Name',
                        ),
                        const SizedBox(height: 10),
                        CustomTextField(
                          onchanged: (val) => bloc.add(PhoneChanged(val)),
                          hintText: 'Phone',
                        ),
                        const SizedBox(height: 10),
                        CustompasswordField(
                          onchanged: (val) =>
                              bloc.add(RegisterPasswordChanged(val)),
                          hintText: 'Password',
                          obscureText: true,
                        ),
                        const SizedBox(height: 10),
                        CustompasswordField(
                          onchanged: (val) =>
                              bloc.add(ConfirmPasswordChanged(val)),
                          hintText: 'Confirm Password',
                          obscureText: true,
                        ),
                        const SizedBox(height: 20),

                        /// Button
                        Custombuton(
                          onTap: () => bloc.add(RegisterSubmitted()),
                          text: 'Register',
                        ),
                        const SizedBox(height: 10),

                        /// Footer
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account?"),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                "Login",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ]),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
