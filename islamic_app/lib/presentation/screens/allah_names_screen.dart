import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_app/presentation/cubit/app_cubit.dart';
import 'package:islamic_app/presentation/cubit/app_state.dart';
import '../widgets/allah_name_card.dart';

class AllahNamesScreen extends StatefulWidget {
  const AllahNamesScreen({super.key});

  @override
  State<AllahNamesScreen> createState() => _AllahNamesScreenState();
}

class _AllahNamesScreenState extends State<AllahNamesScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch data when screen loads
    context.read<AppCubit>().fetchAllahNames();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أسماء الله الحسنى'), centerTitle: true),
      body: BlocBuilder<AppCubit, AppState>(
        builder: (context, state) {
          if (state.status == AppStatus.loading && state.allahNames.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.status == AppStatus.success ||
              state.allahNames.isNotEmpty) {
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: state.allahNames.length,
              itemBuilder: (context, index) {
                return AllahNameCard(allahName: state.allahNames[index]);
              },
            );
          } else if (state.status == AppStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.errorMessage}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AppCubit>().fetchAllahNames();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('No data'));
        },
      ),
    );
  }
}
