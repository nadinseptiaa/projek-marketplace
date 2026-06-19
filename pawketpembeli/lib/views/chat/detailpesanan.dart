import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DetailPesanan extends StatelessWidget {
  const DetailPesanan({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
          // 🌊 Wave biru atas (sedikit remang & muncul di belakang header)
          Positioned(
            top: -20, // dinaikkan sedikit agar lebih kelihatan
            left: 0,
            right: 205,
            child: Opacity(
              opacity: 0.50, // efek remang lembut
              child: Image.asset(
                'assets/images/wavebiru.png',
                fit: BoxFit.fitWidth,
                height: 180,
              ),
            ),
          ),

          // 🌸 Konten utama
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 18.0,
                ),
                child: Column(
                  children: [
                    // 🔹 Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: Color.fromARGB(255, 0, 0, 0),
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "Detail pesanan",
                            style: TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              color: const Color.fromARGB(255, 0, 0, 0),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // 🔸 Estimasi + Info Pengiriman
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Estimasi
                          Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                              color: Color.fromARGB(255, 159, 221, 224),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            child: Text(
                              "Estimasi tiba : 10 Sep - 12 Sep",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),

                          // Info Pengiriman
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Info Pengiriman",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.local_shipping_outlined,
                                      size: 20,
                                      color: Colors.black54,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "JNE Express: 6678222400093326",
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            "Bank Syariah Indonesia",
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 🔸 Alamat Pengiriman
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffE9F8F8),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Alamat Pengiriman",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                color: Colors.black54,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "User (+62 778-5609-5543)\nJalan Medan Banda Aceh Gang Lorong Kelapa Gading No. 3, Dusun D, Bupati Timur, Muara Satu, Kota Lhokseumawe, KOTA LHOKSEUMAWE, MUARA SATU, NANGGROE ACEH DARUSSALAM (NAD), ID, 24353",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 🔸 Luckypetshop sampai total
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xffE8F8F6),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Luckypetshop",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 10),

                          _productRow(
                            context,
                            title:
                                "Susu Kucing 20gr Growssy Milk Kitten Cat 20 gram Baby Milk per 1 Sachet",
                            price: "Rp. 5.000",
                            imagePath: "assets/images/kitten.png",
                          ),
                          const SizedBox(height: 10),
                          _productRow(
                            context,
                            title:
                                "Mangkok Keramik Anabul Makan Minum Anjing Kucing Ceramic Bowl",
                            price: "Rp. 43.598",
                            imagePath: "assets/images/tempat_makan.png",
                          ),

                          const SizedBox(height: 15),
                          Divider(color: Colors.grey.shade300),
                          const SizedBox(height: 8),

                          _summaryRow("Subtotal Produk", "Rp. 48.598"),
                          const SizedBox(height: 6),
                          _summaryRow("Subtotal Pengiriman", "Rp. 25.000"),
                          const SizedBox(height: 6),
                          _summaryRow(
                            "Subtotal Diskon Pengiriman",
                            "-Rp. 25.000",
                          ),
                          const SizedBox(height: 6),
                          _summaryRow("Biaya Layanan", "Rp. 3.000"),
                          const SizedBox(height: 12),
                          Divider(color: Colors.grey.shade400),
                          const SizedBox(height: 8),
                          _totalRow("Total Pesanan", "Rp. 51.598"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 🔸 Info tambahan
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffE9F8F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _smallInfoRow("No. Pesanan", "667846HYE66467"),
                          const SizedBox(height: 8),
                          _smallInfoRow(
                            "Metode Pembayaran",
                            "Bank Syariah Indonesia",
                          ),
                          const SizedBox(height: 8),
                          _smallInfoRow("Waktu Pemesanan", "2 Sep 2025 14:30"),
                          const SizedBox(height: 8),
                          _smallInfoRow("Waktu Pengiriman", "3 Sep 2025 10:54"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // 🔹 Tombol Selesai
                    SizedBox(
                      width: w * 0.45,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffA8DADC),
                          elevation: 6,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Selesai",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔧 Produk item
  Widget _productRow(
    BuildContext context, {
    required String title,
    required String price,
    required String imagePath,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
      Text(value, style: TextStyle(fontSize: 12, color: Colors.black87)),
    ],
  );

  Widget _totalRow(String label, String value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
      Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
    ],
  );

  Widget _smallInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
