import 'package:flutter_bloc/flutter_bloc.dart';

class PengajuanCubit extends Cubit<List<String>> {
  PengajuanCubit() : super(const []);
  int get totalPengajuan => state.length;
  void tambah(String nama) {
    if (!state.contains(nama)) emit([...state, nama]);
  }

  void hapus(String nama) => emit(state.where((e) => e != nama).toList());
  void kosongkan() => emit(const []);
}