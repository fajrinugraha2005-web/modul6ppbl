import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/favorit_cubit.dart';
import 'cubit/pengajuan_cubit.dart';
import 'cubit/theme_cubit.dart';
import 'pages/layanan.dart';
import 'pages/rincian.dart';
import 'pages/warga.dart';

void main() => runApp(const NusantaraApp());

ThemeData tema(Brightness b) => ThemeData(
    colorScheme:
        ColorScheme.fromSeed(seedColor: Colors.blue, brightness: b));

class NusantaraApp extends StatelessWidget {
  const NusantaraApp({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => FavoritCubit()),
          BlocProvider(create: (_) => PengajuanCubit()),
          BlocProvider(create: (_) => ThemeCubit()),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, mode) => MaterialApp(
            title: 'Nusantara Cerdas',
            theme: tema(Brightness.light),
            darkTheme: tema(Brightness.dark),
            themeMode: mode,
            routes: {
              '/': (_) => const Kerangka(),
              '/rincian': (_) => const RincianPage(),
            },
          ),
        ),
      );
}

class Kerangka extends StatefulWidget {
  const Kerangka({super.key});

  @override
  State<Kerangka> createState() => _KerangkaState();
}

class _KerangkaState extends State<Kerangka> {
  int indeks = 0;
  static const judul = ['Beranda', 'Layanan', 'Warga'];

  void pilih(int i) => setState(() => indeks = i);

  Widget ikonWarga() => BlocSelector<PengajuanCubit, List<String>, int>(
        selector: (s) => s.length,
        builder: (context, total) => Badge(
          isLabelVisible: total > 0,
          label: Text('$total'),
          child: const Icon(Icons.people),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width >= 600;
    final ikon = <Widget>[
      const Icon(Icons.home),
      const Icon(Icons.apps),
      ikonWarga(),
    ];
    const halaman = <Widget>[
      Center(child: Text('Selamat datang, Warga!')),
      LayananPage(),
      WargaPage(),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(judul[indeks])),
      drawer: NavigationDrawer(
        selectedIndex: indeks,
        onDestinationSelected: (i) {
          Navigator.pop(context);
          pilih(i);
        },
        children: [
          for (final j in judul)
            NavigationDrawerDestination(
                icon: const Icon(Icons.chevron_right), label: Text(j)),
        ],
      ),
      body: lebar
          ? Row(children: [
              NavigationRail(
                selectedIndex: indeks,
                onDestinationSelected: pilih,
                labelType: NavigationRailLabelType.all,
                destinations: [
                  for (var i = 0; i < 3; i++)
                    NavigationRailDestination(
                        icon: ikon[i], label: Text(judul[i])),
                ],
              ),
              Expanded(child: halaman[indeks]),
            ])
          : halaman[indeks],
      bottomNavigationBar: lebar
          ? null
          : NavigationBar(
              selectedIndex: indeks,
              onDestinationSelected: pilih,
              destinations: [
                for (var i = 0; i < 3; i++)
                  NavigationDestination(icon: ikon[i], label: judul[i]),
              ],
            ),
    );
  }
}