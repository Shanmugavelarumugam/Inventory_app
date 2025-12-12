import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/inventory/inventory_bloc.dart';

class LowStockScreen extends StatelessWidget {
  const LowStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Low Stock Items')),
      body: BlocBuilder<InventoryBloc, InventoryState>(
        builder: (context, state) {
          if (state is InventoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is LowStockLoaded) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('Stock: ${item.stock}'),
                  trailing: Text('₹${item.stockValue.toStringAsFixed(2)}'),
                );
              },
            );
          } else if (state is InventoryError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Load low stock items'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<InventoryBloc>().add(LoadLowStockEvent());
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
