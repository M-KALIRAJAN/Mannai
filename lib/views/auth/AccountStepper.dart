import 'package:flutter/material.dart';
import 'package:mannai_user_app/constants/app_consts.dart';
import 'package:mannai_user_app/views/auth/individual/Address.dart';
import 'package:mannai_user_app/views/auth/individual/individual.dart';

class AccountStepper extends StatefulWidget {
  const AccountStepper({super.key});

  @override
  State<AccountStepper> createState() => _AccountStepperState();
}

class _AccountStepperState extends State<AccountStepper> {
  int _currentStep = 0;

  final _formKeyIndividual = GlobalKey<FormState>();
  final _formKeyAddress = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
            primary: AppColors.btn_primery,
            secondary: Colors.blue,
          ),
        ),
        child: Stepper(
          type: StepperType.horizontal,
          currentStep: _currentStep,

          // onStepCancel: () {
          //   if (_currentStep > 0) {
          //     setState(() => _currentStep -= 1);
          //   }
          // },

          //REMOVE default buttons
          controlsBuilder: (context, details) {
            return const SizedBox.shrink();
          },
          steps: [
            Step(
              title: const Text("Individual", style: TextStyle(fontSize: 11)),
              isActive: _currentStep >= 0,
              state: _currentStep > 0 ? StepState.complete : StepState.indexed,
              content: Form(
                key: _formKeyIndividual,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IndividualSignupView(
                    onNext: () {
                      if (_currentStep == 0) {
                        if (_formKeyIndividual.currentState!.validate()) {
                          setState(() => _currentStep += 1);
                        }
                      } else if (_currentStep == 1) {
                        if (_formKeyAddress.currentState!.validate()) {
                          // FINAL SUBMISSION
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Account Created Successfully!"),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ),
              ),
            ),
            Step(
              title: const Text("Address", style: TextStyle(fontSize: 11)),
              isActive: _currentStep >= 1,
              state: _currentStep == 1 ? StepState.indexed : StepState.disabled,
              content: Form(
                key: _formKeyAddress,

                child: Container(child: Address()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
