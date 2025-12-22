import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/features/auth/bloc/auth_bloc.dart';
import 'package:isd_application/models/user.dart';
import 'package:isd_application/widgets/my_text_field.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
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
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,

            children: [
              MyTextField(
                controller: _fullNameController,
                label: 'Full Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _phoneController,
                label: 'Phone',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),

              MyTextField(
                controller: _emailController,
                label: 'Email',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _passwordController,
                label: 'Password',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  if (value.length < 6) {
                    return 'Password should be atleast 6 letters';
                  }
                  return null;
                },
              ),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  bool isEmployee = state.isEmployee;
                  final authBloc = context.read<AuthBloc>();
                  return Column(
                    children: [
                      Row(
                        spacing: 4,
                        children: [
                          Checkbox(
                            visualDensity: VisualDensity(horizontal: -4),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: !isEmployee,
                            onChanged: (value) {
                              authBloc.add(
                                EmployeeToggleEvent(isEmployee: value!),
                              );
                            },
                          ),
                          Text('Not Hafele ISD'),

                          SizedBox(width: 16),
                          Checkbox(
                            visualDensity: VisualDensity(horizontal: -4),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: isEmployee,
                            onChanged: (value) {
                              authBloc.add(
                                EmployeeToggleEvent(isEmployee: value!),
                              );
                            },
                          ),
                          Text('Hafele ISD'),
                        ],
                      ),
                      AnimatedSize(
                        duration: Duration(milliseconds: 200),
                        child: MyTextField(
                          controller: _employeeIdController,
                          label: isEmployee ? 'Employee ID' : 'Trizone ID',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'This field is required';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),

              MyTextField(
                controller: _shopNameController,
                label: 'Shop Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _cityController,
                label: 'City',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _districtController,
                label: 'District',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _stateController,
                label: 'State',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),

              MyTextField(
                controller: _bankNameController,
                label: 'Bank Name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _accountNoController,
                label: 'Account Number',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),

              MyTextField(
                controller: _ifscController,
                label: 'IFSC',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
              MyTextField(controller: _upiController, label: 'UPI'),

              SizedBox(height: 8),
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      state.isLoading
                          ? const CircularProgressIndicator()
                          : FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  OnSignupPressed(
                                    MyUser(
                                      uid: '',
                                      role: 'user',
                                      email: _emailController.text.trim(),
                                      fullName: _fullNameController.text.trim(),
                                      phoneNo: _phoneController.text.trim(),
                                      city: _cityController.text.trim(),
                                      district: _districtController.text.trim(),
                                      state: _stateController.text.trim(),
                                      shopName: _shopNameController.text.trim(),
                                      bankName: _bankNameController.text.trim(),
                                      accountNo:
                                          _accountNoController.text.trim(),
                                      ifsc: _ifscController.text.trim(),
                                      upi: _upiController.text.trim(),
                                      employeeId:
                                          _employeeIdController.text.trim(),
                                      isEmployee: state.isEmployee,
                                    ),
                                    _passwordController.text.trim(),
                                  ),
                                );
                              }
                            },
                            child: const Text('Sign Up'),
                          ),
                      if (state.error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 16.0),
                          child: Text(
                            state.error!,
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                        ),
                    ],
                  );
                },
              ),

              SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }
}
