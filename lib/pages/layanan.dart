import 'package:flutter/material.dart';
import '../data/layanan.dart';
import '../widgets/kartu_layanan.dart';

class LayananPage extends StatelessWidget {
  const LayananPage({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: layananPerBidang.length,
        child: Column(children: [
          TabBar(tabs: [for (final b in layananPerBidang.keys) Tab(text: b)]),
          Expanded(
            child: TabBarView(children: [
              for (final daftar in layananPerBidang.values)
                ListView(children: [
                  for (final n in daftar) KartuLayanan(nama: n),
                ]),
            ]),
          ),
        ]),
      );
}