import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login.dart';
import 'dart:async';

class SignUpPenjualPage extends StatefulWidget {
  const SignUpPenjualPage({super.key});

  @override
  State<SignUpPenjualPage> createState() => _SignUpPenjualPageState();
}

class _SignUpPenjualPageState extends State<SignUpPenjualPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController namaTokoController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  // Role dikunci sebagai penjual
  final String _role = 'penjual';

  @override
  void dispose() {
    nameController.dispose();
    namaTokoController.dispose();
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _registerUser() async {
    final name = nameController.text.trim();
    final namaToko = namaTokoController.text.trim();
    final email = emailController.text.trim();
    final username = usernameController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty ||
        namaToko.isEmpty ||
        email.isEmpty ||
        username.isEmpty ||
        password.isEmpty) {
      _showErrorSnackBar('Semua field harus diisi.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      _showErrorSnackBar('Format email tidak valid.');
      return;
    }

    if (password.length < 6) {
      _showErrorSnackBar('Password minimal 6 karakter.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      print("STEP 1: MULAI REGISTER");

      // 🔹 1. Firebase Auth
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      print("STEP 2: AUTH BERHASIL");

      final String uid = userCredential.user!.uid;

      // 🔹 2. Update display name
      await userCredential.user!.updateDisplayName(name);

      print("STEP 3: UPDATE PROFILE BERHASIL");

      // 🔹 3. Simpan ke Firestore (PAKAI TIMEOUT 🔥)
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set({
            'uid': uid,
            'nama': name,
            'namaToko': namaToko,
            'email': email,
            'username': username,
            'role': _role,
            'createdAt': FieldValue.serverTimestamp(),
          })
          .timeout(const Duration(seconds: 5));

      print("STEP 4: FIRESTORE BERHASIL");

      if (!mounted) return;

      setState(() => _isLoading = false);

      _showSuccessDialog(context);
    } on FirebaseAuthException catch (e) {
      print("ERROR AUTH: ${e.code}");

      String message = 'Terjadi kesalahan. Coba lagi.';
      if (e.code == 'email-already-in-use') {
        message = 'Email sudah terdaftar.';
      } else if (e.code == 'invalid-email') {
        message = 'Format email tidak valid.';
      } else if (e.code == 'weak-password') {
        message = 'Password terlalu lemah.';
      } else if (e.code == 'network-request-failed') {
        message = 'Tidak ada koneksi internet.';
      }

      _showErrorSnackBar(message);
    } on TimeoutException {
      print("ERROR: FIRESTORE TIMEOUT");

      _showErrorSnackBar('Koneksi lambat. Coba lagi.');
    } catch (e) {
      print("ERROR UMUM: $e");

      _showErrorSnackBar('Terjadi error: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tombol back & judul
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFE9A9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.brown,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Daftar Penjual",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5C4033),
                        shadows: [
                          Shadow(
                            offset: Offset(1, 1),
                            blurRadius: 2,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Header ilustrasi
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        'assets/images/registrasi.png',
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Selamat Datang di PawKet!",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C4033),
                          ),
                        ),
                        Text(
                          "Buat akun penjual baru",
                          style: TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 35),

                // Badge role penjual
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE9A9),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFD2A29F)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.store_outlined,
                        size: 16,
                        color: Color(0xFF5C4033),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Mendaftar sebagai Penjual",
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF5C4033),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),

                // Form input
                _buildLabel("Nama Lengkap :"),
                _buildTextField(
                  controller: nameController,
                  hint: 'Masukkan nama lengkap',
                ),
                const SizedBox(height: 15),

                _buildLabel("Nama Toko :"),
                _buildTextField(
                  controller: namaTokoController,
                  hint: 'Masukkan nama toko Anda',
                  prefixIcon: Icons.storefront_outlined,
                ),
                const SizedBox(height: 15),

                _buildLabel("Email :"),
                _buildTextField(
                  controller: emailController,
                  hint: 'contoh@email.com',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 15),

                _buildLabel("Username :"),
                _buildTextField(
                  controller: usernameController,
                  hint: 'Buat username unik',
                ),
                const SizedBox(height: 15),

                _buildLabel("Password :"),
                _buildPasswordField(),
                const SizedBox(height: 30),

                // Tombol daftar
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD2A29F),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 4,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: _isLoading ? null : _registerUser,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            "Daftar",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 15),

                // Link ke login
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    ),
                    child: RichText(
                      text: const TextSpan(
                        text: 'Sudah punya akun? ',
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                        children: [
                          TextSpan(
                            text: 'Masuk',
                            style: TextStyle(
                              color: Color(0xFFD2A29F),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF5C4033),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    String hint = '',
    TextInputType keyboardType = TextInputType.text,
    IconData? prefixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Colors.black26, offset: Offset(2, 3), blurRadius: 4),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black38, fontSize: 13),
          border: InputBorder.none,
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: Colors.brown.withOpacity(0.4), size: 20)
              : null,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(color: Colors.black26, offset: Offset(2, 3), blurRadius: 4),
        ],
      ),
      child: TextField(
        controller: passwordController,
        obscureText: _obscurePassword,
        decoration: InputDecoration(
          hintText: 'Minimal 6 karakter',
          hintStyle: const TextStyle(color: Colors.black38, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 15,
          ),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.brown.withOpacity(0.5),
              size: 20,
            ),
            onPressed: () =>
                setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext ctx) {
        return Center(
          child: Stack(
            children: [
              Container(color: Colors.black54),
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFAF5),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        offset: Offset(2, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 60,
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        "Toko Anda Berhasil Didaftarkan!\nSelamat Berjualan di PawKet!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF5C4033),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 50,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Lanjutkan",
                          style: TextStyle(
                            color: Colors.brown,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
