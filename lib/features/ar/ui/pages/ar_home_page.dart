import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/ar_cubit.dart';
import '../bloc/state/ar_state.dart';

class ArHomePage extends StatelessWidget {
  const ArHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArCubit()..checkArSupport(),
      child: Scaffold(
        appBar: AppBar(title: const Text('AR Demo')),
        body: BlocBuilder<ArCubit, ArState>(
          builder: (context, state) {
            return Center(
              child: state.isSupported
                  ? ElevatedButton(
                onPressed: () =>
                    context.read<ArCubit>().openAr(),
                child: const Text('Open AR View'),
              )
                  : const Text('AR not supported'),
            );
          },
        ),
      ),
    );
  }
}

