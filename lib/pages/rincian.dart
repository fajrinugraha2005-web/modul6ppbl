import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/pengajuan_cubit.dart';

class RincianPage extends StatefulWidget {
  const RincianPage({super.key});

  @override
  State<RincianPage> createState() => _RincianPageState();
}

class _RincianPageState extends State<RincianPage> {
  bool mengirim = false;

  Future<void> ajukan(String nama) async {
    setState(() => mengirim = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.read<PengajuanCubit>().tambah(nama);
    Navigator.pop(context, nama);
  }

  @override
  Widget build(BuildContext context) {
    final nama = ModalRoute.of(context)!.settings.arguments as String;
    return PopScope(
      canPop: !mengirim,
      child: Scaffold(
        appBar: AppBar(title: Text(nama)),
        body: Center(
          child: FilledButton(
            onPressed: mengirim ? null : () => ajukan(nama),
            child: mengirim
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Ajukan Permohonan'),
          ),
        ),
      ),
    );
  }
}