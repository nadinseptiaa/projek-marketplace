import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/keranjang/pengiriman_bottomsheet.dart';
import 'package:pawketpembeli/views/keranjang/metode_pembayaran_bottomsheet.dart';
import 'package:pawketpembeli/views/keranjang/pilih_voucher_bottomsheet.dart';
import 'package:pawketpembeli/views/keranjang/pembayaran.dart'; // ✅ sudah benar

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String? jasaPengiriman;
  String? metodePembayaran;
  String? voucher;
  double totalHarga = 48598; // Total awal tanpa voucher

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3ECE3),
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 6,
                          offset: const Offset(2, 3),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    "Checkout",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // 🔹 Alamat Pengiriman
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFD8EAEF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Alamat Pengiriman",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text("Ubah >", style: TextStyle(color: Colors.black54)),
                    ],
                  ),
                  Divider(thickness: 1, color: Colors.black26),
                  SizedBox(height: 4),
                  Text(
                    "📍 User (+62 778-5609-5543)\nJalan Medan Banda Aceh Gang Lorong Kelapa Gading No. 3, Dusun B, Batuphat Timur, Muara Satu, Kota Lhokseumawe",
                    style: TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            // 🔹 List Produk
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  const ItemKeranjang(
                    imagePath: 'assets/images/keranjang1.png',
                    title:
                        'Susu Kucing 20gr Growssy Milk Kitten Cat 20 gram Baby Milk per 1 Sachet',
                    price: 5000,
                  ),
                  const ItemKeranjang(
                    imagePath: 'assets/images/keranjang2.png',
                    title:
                        'Mangkok Mangkuk Keramik Anabul Makan Minum Anjing Kucing Ceramic...',
                    price: 43598,
                  ),
                  const SizedBox(height: 12),

                  // 🔹 Pilihan tambahan
                  PilihanTile(
                    icon: Icons.local_shipping_outlined,
                    text: 'Pilih Jasa Pengiriman',
                    valueText: jasaPengiriman,
                    onTap: () async {
                      final hasil = await showModalBottomSheet<String>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) =>
                            const PilihJasaPengirimanBottomSheet(),
                      );
                      if (hasil != null) {
                        setState(() => jasaPengiriman = hasil);
                      }
                    },
                  ),
                  PilihanTile(
                    icon: Icons.credit_card_outlined,
                    text: 'Pilih Metode Pembayaran',
                    valueText: metodePembayaran,
                    onTap: () async {
                      final hasil = await showModalBottomSheet<String>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) =>
                            const PilihMetodePembayaranBottomSheet(),
                      );
                      if (hasil != null) {
                        setState(() => metodePembayaran = hasil);
                      }
                    },
                  ),
                  PilihanTile(
                    icon: Icons.discount_outlined,
                    text: 'Pilih Voucher Diskon',
                    valueText: voucher,
                    onTap: () async {
                      final hasil = await showModalBottomSheet<String>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const PilihVoucherBottomSheet(),
                      );

                      if (hasil != null) {
                        setState(() {
                          voucher = hasil;

                          if (hasil == "Gratis Ongkir 100%") {
                            totalHarga = 38598;
                          } else if (hasil == "Gratis Ongkir Extra") {
                            totalHarga = 43598;
                          } else {
                            totalHarga = 48598;
                          }
                        });
                      }
                    },
                  ),
                ],
              ),
            ),

            // 🔹 Bottom total + checkout
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: const BoxDecoration(
                color: Color(0xFFD8EAEF),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Harga :',
                        style: TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rp. ${totalHarga.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),

                  // ✅ Tombol Checkout — ke PembayaranPage
                  ElevatedButton(
                    onPressed: () {
                      if (metodePembayaran == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Silakan pilih metode pembayaran dulu!",
                            ),
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PembayaranPage(
                            metodePembayaran: metodePembayaran!,
                            totalPembayaran: totalHarga,
                            batasPembayaran: DateTime.now().add(
                              const Duration(hours: 1),
                            ),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF05650),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 10,
                      ),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Checkout',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ ItemKeranjang
class ItemKeranjang extends StatelessWidget {
  final String imagePath;
  final String title;
  final int price;

  const ItemKeranjang({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFD8EAEF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  'Rp. $price',
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.delete_outline),
        ],
      ),
    );
  }
}

// ✅ PilihanTile
class PilihanTile extends StatelessWidget {
  final IconData icon;
  final String text;
  final String? valueText;
  final VoidCallback onTap;

  const PilihanTile({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
    this.valueText,
  });

  @override
  Widget build(BuildContext context) {
    final bool isVoucher = text.contains("Voucher");

    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFD8EAEF),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                valueText != null
                    ? (isVoucher ? "Voucher Dipakai ($valueText)" : valueText!)
                    : text,
                style: TextStyle(
                  color: valueText != null ? Colors.black : Colors.black54,
                  fontWeight: valueText != null
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }
}
