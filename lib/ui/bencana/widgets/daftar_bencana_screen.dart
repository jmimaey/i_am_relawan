import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:iam_relawan/domain/models/bencana_list.dart';
import 'package:iam_relawan/ui/bencana/view_models/bencana_view_model.dart';

class DaftarBencanaScreen extends ConsumerStatefulWidget {
  const DaftarBencanaScreen({super.key});

  @override
  ConsumerState<DaftarBencanaScreen> createState() => 
    _DaftarBencanaScreenState();
}

class _DaftarBencanaScreenState extends ConsumerState<DaftarBencanaScreen> {
  @override
  Widget build(BuildContext context) {
    final dataBencanaList = ref.watch(bencanaViewModelProvider);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 244, 244),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 252, 244, 244),
        title: const Center(
          child: Text(
            'Daftar Bencana',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children:[
                  Expanded(
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 1,
                            blurStyle: BlurStyle.normal,
                            offset: const Offset(1, 1),
                            color: Colors.black.withAlpha(50),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Type name or address...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Semantics(
                    label: 'Filter',
                    hint: 'Tombol filter daftar bencana. ketuk 2 kali untuk mengaksesnya',
                    button: true,
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        height: 55,
                        width: 55,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 1,
                              blurStyle: BlurStyle.normal,
                              offset: const Offset(1, 1),
                              color: Colors.black.withAlpha(50),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.settings),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: dataBencanaList.when(
                  error: (error, stackTrace) => Center(
                    child: Text(
                      'Gagal memuat data: $error',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  data: (list) {
                    if (list.isEmpty) {
                      return Center(
                        child: Text(
                          'Tidak ada data bencana',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    }
                    return ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final dataBencana = list[index];
                        return Dismissible(
                          key: ValueKey(dataBencana.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 24),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.error,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Semantics(
                              label: 'Hapus Laporan',
                              child: Icon(
                                Icons.delete,
                                color: Theme.of(context).colorScheme.onError,
                              ),
                            ),
                          ),
                          confirmDismiss: (direction) async {
                            final konfirmasi = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text('Hapus laporan?'),
                                content: Text(
                                  'Laporan "${dataBencana.name}" akan dihapus.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text('Batal'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: const Text('Hapus'),
                                  ),
                                ],
                              ),
                            );
                            if (konfirmasi == true) {
                              return await ref
                                  .read(bencanaViewModelProvider.notifier)
                                  .deleteBencana(dataBencana.id!);
                            }
                            return false;
                          },
                          onDismissed: (direction) {},
                          child: DataBencanaCard(dataBencana: dataBencana),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Semantics(
        label: 'Tambah laporan bencana baru',
        button: true,
        child: FloatingActionButton(
          onPressed: () => context.goNamed('tambah'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class DataBencanaCard extends StatelessWidget {
  const DataBencanaCard({super.key, required this.dataBencana});

  final BencanaList dataBencana;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: InkWell(
        onTap: () {
          context.goNamed(
            'detail',
            pathParameters: {'id': dataBencana.id.toString()},
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: const Color.fromARGB(225, 182, 29, 29),
                    ),
                    child: const Icon(
                      Icons.local_fire_department,
                      color: Colors.white,
                      size: 45,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            dataBencana.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          const Icon(Icons.star, size: 20, color: Colors.amberAccent),
                        ],
                      ),
                      Divider(
                        color: Colors.grey.withAlpha(100),
                        thickness: 0.5,
                        height: 10,
                      ),
                      Text(
                        dataBencana.createdAt,
                        style: const TextStyle(
                          fontWeight: FontWeight.w300,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        dataBencana.location,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}