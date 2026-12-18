import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorit_cubit.dart';
import '../cubit/pengajuan_cubit.dart';
import '../cubit/theme_cubit.dart';
import '../widgets/kartu_layanan.dart';

class WargaPage extends StatelessWidget {
  const WargaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(12), children: [
      SwitchListTile(
        title: const Text('Mode gelap'),
        value: Theme.of(context).brightness == Brightness.dark,
        onChanged: (v) => context.read<ThemeCubit>().ubah(v),
      ),
      const Text('Layanan Favorit'),
      BlocBuilder<FavoritCubit, Set<String>>(
        builder: (context, favorit) => Column(children: [
          if (favorit.isEmpty) const Text('Belum ada favorit'),
          for (final n in favorit) KartuLayanan(key: ValueKey(n), nama: n),
        ]),
      ),
      const SizedBox(height: 16),
      const Text('Keranjang Pengajuan'),
      BlocBuilder<PengajuanCubit, List<String>>(
        builder: (context, daftar) {
          final cubit = context.read<PengajuanCubit>();
          return Column(children: [
            if (daftar.isEmpty) const Text('Belum ada pengajuan'),
            for (final n in daftar)
              ListTile(
                title: Text(n),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => cubit.hapus(n),
                ),
              ),
            if (daftar.isNotEmpty)
              FilledButton(
                onPressed: () {
                  cubit.kosongkan();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Pengajuan terkirim (simulasi)')));
                },
                child: Text('Kirim semua (${daftar.length})'),
              ),
          ]);
        },
      ),
    ]);
  }
}