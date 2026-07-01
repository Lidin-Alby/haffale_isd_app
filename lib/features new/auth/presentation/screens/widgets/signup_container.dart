import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/constants/my_font.dart';
import 'package:isd_application/core/di/injection_container.dart';
import 'package:isd_application/shared/entities/my_user.dart';
import 'package:isd_application/features%20new/auth/domain/usecases/signup.dart';
import 'package:isd_application/features%20new/auth/presentation/cubits/signup_cubit.dart';
import 'package:isd_application/shared/widgets/my_container.dart';
import 'package:isd_application/shared/widgets/my_text_field.dart';

class SignupContainer extends StatefulWidget {
  const SignupContainer({super.key});

  @override
  State<SignupContainer> createState() => _SignupContainerState();
}

class _SignupContainerState extends State<SignupContainer> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _districtController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _employeeIdController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accountNoController = TextEditingController();
  final TextEditingController _ifscController = TextEditingController();
  final TextEditingController _upiController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final ValueNotifier<bool> _isEmployee = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => SignupCubit(sl<Signup>()),
        child: MyContainer(
          padding: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                'Create Account',
                style: myFont.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              MyTextField(controller: _fullNameController, label: 'Full Name'),
              MyTextField(controller: _phoneController, label: 'Phone'),
              MyTextField(controller: _emailController, label: 'Email'),
              MyTextField(controller: _passwordController, label: 'Password'),
              ValueListenableBuilder(
                valueListenable: _isEmployee,
                builder: (context, value, child) {
                  return Column(
                    children: [
                      Row(
                        spacing: 4,
                        children: [
                          Checkbox(
                            visualDensity: VisualDensity(horizontal: -4),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: !value,
                            onChanged: (value) {
                              _isEmployee.value = !value!;
                            },
                          ),
                          Text('Not Hafele ISD'),

                          SizedBox(width: 16),
                          Checkbox(
                            visualDensity: VisualDensity(horizontal: -4),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: value,
                            onChanged: (value) {
                              _isEmployee.value = value!;
                            },
                          ),
                          Text('Hafele ISD'),
                        ],
                      ),
                      AnimatedSize(
                        duration: Duration(milliseconds: 200),
                        child: MyTextField(
                          controller: _employeeIdController,
                          label: value ? 'Employee ID' : 'Trizone ID',
                        ),
                      ),
                    ],
                  );
                },
              ),
              MyTextField(controller: _shopNameController, label: 'Shop Name'),
              MyTextField(controller: _cityController, label: 'City'),
              MyTextField(controller: _districtController, label: 'District'),
              MyTextField(controller: _stateController, label: 'State'),
              MyTextField(controller: _bankNameController, label: 'Bank Name'),
              MyTextField(
                controller: _accountNoController,
                label: 'Account Number',
              ),

              MyTextField(controller: _ifscController, label: 'IFSC'),
              MyTextField(controller: _upiController, label: 'UPI'),

              SizedBox(),

              BlocBuilder<SignupCubit, SignupState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      state is SignupLoading
                          ? Center(child: CircularProgressIndicator())
                          : SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              iconAlignment: IconAlignment.end,
                              style: FilledButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed:
                                  () => context
                                      .read<SignupCubit>()
                                      .onSignupSubmit(
                                        MyUser(
                                          uid: '',

                                          email: _emailController.text.trim(),
                                          fullName:
                                              _fullNameController.text.trim(),
                                          phoneNo: _phoneController.text.trim(),
                                          city: _cityController.text.trim(),
                                          district:
                                              _districtController.text.trim(),
                                          state: _stateController.text.trim(),
                                          shopName:
                                              _shopNameController.text.trim(),
                                          bankName:
                                              _bankNameController.text.trim(),
                                          accountNo:
                                              _accountNoController.text.trim(),
                                          ifsc: _ifscController.text.trim(),
                                          upi: _upiController.text.trim(),
                                          employeeId:
                                              _employeeIdController.text.trim(),
                                          isEmployee: _isEmployee.value,
                                        ),
                                        _passwordController.text.trim(),
                                      ),
                              icon: Icon(Icons.arrow_forward),
                              label: Text('Sign up'),
                            ),
                          ),
                      if (state is SignupError)
                        Text(
                          state.message!,
                          style: myFont.copyWith(color: Colors.red),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
