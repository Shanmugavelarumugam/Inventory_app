import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/inventory/inventory_bloc.dart';

class InventorySummaryScreen extends StatelessWidget {
  const InventorySummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inventory Summary')),
      body: BlocBuilder<InventoryBloc, InventoryState>(
        builder: (context, state) {
          if (state is InventoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is InventorySummaryLoaded) {
            final items = state.summary.items;
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(item.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Stock: ${item.stock}'),
                        Text('Purchase Price: ₹${item.purchasePrice}'),
                        Text('Sale Price: ₹${item.salePrice}'),
                      ],
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '₹${item.stockValue.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Stock Value',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is InventoryError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Load inventory summary'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<InventoryBloc>().add(LoadInventorySummaryEvent());
        },
        child: const Icon(Icons.summarize),
      ),
    );
  }
}
