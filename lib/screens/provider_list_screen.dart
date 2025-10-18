import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/provider_provider.dart';

class ProviderListScreen extends StatelessWidget {
  const ProviderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerProvider = Provider.of<ProviderProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Proveedores')),
      body: FutureBuilder(
        future: providerProvider.fetchProviders(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
          final providers = providerProvider.providerList;
          if (providers.isEmpty) return const Center(child: Text('No hay proveedores'));
          return ListView.builder(
            itemCount: providers.length,
            itemBuilder: (ctx, i) {
              final prov = providers[i];
              return ListTile(
                title: Text('${prov['provider_name']} ${prov['provider_last_name']}'),
                subtitle: Text(prov['provider_mail']),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => providerProvider.deleteProvider(prov['provider_id'].toString()),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
