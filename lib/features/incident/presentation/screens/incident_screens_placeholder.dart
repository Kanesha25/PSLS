import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Step1CategoryScreen extends StatelessWidget {
  const Step1CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step 1: Category')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/incident/step2'),
          child: const Text('Select Category -> Next'),
        ),
      ),
    );
  }
}

class Step2SubcategoryScreen extends StatelessWidget {
  const Step2SubcategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step 2: Subcategory')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/incident/step3'),
          child: const Text('Select Subcategory -> Next'),
        ),
      ),
    );
  }
}

class Step3DetailsScreen extends StatelessWidget {
  const Step3DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step 3: Details')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/incident/step4'),
          child: const Text('Enter Details -> Next'),
        ),
      ),
    );
  }
}

class Step4ReporterScreen extends StatelessWidget {
  const Step4ReporterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step 4: Reporter')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.push('/incident/step5'),
          child: const Text('Enter Info -> Next'),
        ),
      ),
    );
  }
}

class Step5ReviewScreen extends StatelessWidget {
  const Step5ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step 5: Review')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('/dashboard'), // Or confirmation
          child: const Text('Submit Report'),
        ),
      ),
    );
  }
}
