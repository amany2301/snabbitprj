import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (state is HomeError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${state.message}'),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(LoadUserProfile());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        
        if (state is HomeLoaded) {
          final profile = state.userProfile;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back, ${profile.name}!',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Let\'s manage your finances together',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Financial Overview
                Text(
                  'Financial Overview',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              const Icon(Icons.arrow_upward, color: Colors.green),
                              const SizedBox(height: 8),
                              Text(
                                'Monthly Income',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '\$${profile.monthlyIncome.toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              const Icon(Icons.arrow_downward, color: Colors.red),
                              const SizedBox(height: 8),
                              Text(
                                'Monthly Expenses',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                '\$${profile.monthlyExpenses.toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Savings
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Icon(Icons.savings, color: Colors.blue),
                        const SizedBox(height: 8),
                        Text(
                          'Monthly Savings',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(
                          '\$${(profile.monthlyIncome - profile.monthlyExpenses).toStringAsFixed(0)}',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                
                // Financial Goals
                Text(
                  'Your Financial Goals',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                ...profile.financialGoals.map((goal) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.flag),
                    title: Text(goal),
                  ),
                )),
              ],
            ),
          );
        }
        
        return const Center(child: Text('Something went wrong'));
      },
    );
  }
}
