import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/purchase/purchase_bloc.dart';

class PurchasesScreen extends StatelessWidget {
  const PurchasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchases'),
        actions: [
          IconButton(
            onPressed: () {
              // Navigate to add purchase screen
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: BlocBuilder<PurchaseBloc, PurchaseState>(
        builder: (context, state) {
          if (state is PurchaseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PurchasesLoaded) {
            return ListView.builder(
              itemCount: state.purchases.length,
              itemBuilder: (context, index) {
                final purchase = state.purchases[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(purchase.invoiceNumber),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Supplier: ${purchase.supplierName}'),
                        Text(
                          'Date: ${purchase.purchaseDate.toLocal().toString().split(' ')[0]}',
                        ),
                        Text('Items: ${purchase.items.length}'),
                      ],
                    ),
                    trailing: Text(
                      '₹${purchase.totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    onTap: () {
                      // Navigate to purchase details
                    },
                  ),
                );
              },
            );
          } else if (state is PurchaseError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Load purchases'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PurchaseBloc>().add(LoadAllPurchasesEvent());
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
