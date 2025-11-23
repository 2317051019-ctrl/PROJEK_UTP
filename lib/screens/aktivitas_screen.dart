import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AktivitasScreen extends StatelessWidget {
  const AktivitasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transaksiList = [
      {
        'tipe': 'Transfer',
        'bank': 'BANK BCA - 8909069389',
        'nominal': 'Rp26.500',
        'waktu': '17 Okt 2025 23:43',
        'status': 'Sukses',
      },
      {
        'tipe': 'Transfer',
        'bank': 'BANK BCA - 8909069389',
        'nominal': 'Rp802.500',
        'waktu': '17 Okt 2025 21:46',
        'status': 'Sukses',
      },
      {
        'tipe': 'Pembelian QRIS',
        'bank': 'Bakso Haji Ahmad, RA Basy\n- G613542301',
        'nominal': 'Rp45.000',
        'waktu': '17 Okt 2025 20:48',
        'status': 'Sukses',
      },
      {
        'tipe': 'Pembelian QRIS',
        'bank': 'KANTIN ALWASII QR - 603178721',
        'nominal': 'Rp21.000',
        'waktu': '17 Okt 2025 13:06',
        'status': 'Sukses',
      },
      {
        'tipe': 'Pembelian QRIS',
        'bank': 'Axis - tcGQJVPm9gh868X',
        'nominal': 'Rp4.500',
        'waktu': '17 Okt 2025 11:11',
        'status': 'Sukses',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        centerTitle: true,
        title: const Text(
          "Aktivitas",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: transaksiList.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, color: Colors.grey),
        itemBuilder: (context, index) {
          final t = transaksiList[index];
          return ListTile(
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: Colors.blue.shade50,
              child: Icon(
                t['tipe'] == 'Transfer' ? Icons.attach_money : Icons.qr_code,
                color: AppColors.primaryBlue,
              ),
            ),
            title: Text(
              t['tipe']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            subtitle: Text(
              "${t['bank']}\n${t['nominal']}",
              style: const TextStyle(height: 1.3),
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    t['status']!,
                    style: const TextStyle(color: Colors.green, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  t['waktu']!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primaryBlue,
      unselectedItemColor: Colors.grey,
      currentIndex: 3,
      onTap: (index) {
        if (index == 0) {
          Navigator.pushReplacementNamed(context, '/dashboard');
        } else if (index == 1) {
          Navigator.pushReplacementNamed(context, '/mutasi');
        } else if (index == 2) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Fitur QRIS belum tersedia")),
          );
        } else if (index == 3) {
          Navigator.pushReplacementNamed(context, '/aktivitas');
        } else if (index == 4) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Fitur profile belum tersedia")),
          );
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: "Mutasi"),
        BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: "QRIS"),
        BottomNavigationBarItem(
          icon: Icon(Icons.mail_outline),
          label: "Aktivitas",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: "Akun",
        ),
      ],
    );
  }
}
