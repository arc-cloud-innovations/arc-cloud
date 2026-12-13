import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arc Cloud Home'),
      ),
      body: Center(
        child: viewModel.isLoading
            ? const CircularProgressIndicator()
            : Text(
                viewModel.title,
                style: const TextStyle(fontSize: 24),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: viewModel.fetchTitle,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}