import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorit_cubit.dart';

class KartuLayanan extends StatelessWidget {
  final String nama;
  const KartuLayanan({super.key, required this.nama});

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          title: Text(nama),
          onTap: () async {
            final messenger = ScaffoldMessenger.of(context);
            final hasil = await Navigator.pushNamed(context, '/rincian',
                arguments: nama);
            if (hasil != null) {
              messenger.showSnackBar(
                  SnackBar(content: Text('$hasil berhasil diajukan')));
            }
          },
          trailing: BlocSelector<FavoritCubit, Set<String>, bool>(
            selector: (s) => s.contains(nama),
            builder: (context, favorit) => IconButton(
              icon: Icon(favorit ? Icons.star : Icons.star_border),
              color: favorit ? Theme.of(context).colorScheme.primary : null,
              onPressed: () {
                final cubit = context.read<FavoritCubit>();
                favorit ? cubit.batalTandai(nama) : cubit.tandai(nama);
              },
            ),
          ),
        ),
      );
}