import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:ovchi/views/bottonNav/navPages/orders/orders_page.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/user_provider.dart';

// Telegram konfiguratsiyasi
const String telegramBotToken =
    '8225394587:AAGgLLZQv8RwJr6l50m8fzLbR8OLeYBhTMU';
const String telegramChatId = '532858852';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  File? receiptImage;
  bool isLoading = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        receiptImage = File(image.path);
      });
    }
  }

  Future<void> sendToTelegram({
    required File image,
    required String caption,
  }) async {
    final uri = Uri.parse(
      "https://api.telegram.org/bot$telegramBotToken/sendPhoto",
    );

    try {
      // Rasmni asinxron o'qish
      final multipartFile = await http.MultipartFile.fromPath(
        'photo',
        image.path,
      );

      var request = http.MultipartRequest("POST", uri)
        ..fields['chat_id'] = telegramChatId
        ..fields['caption'] = caption
        ..files.add(multipartFile);

      // So'rovni yuborish va timeout
      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 20),
        onTimeout: () {
          throw Exception("Internet juda sekin, iltimos qayta urinib ko‘ring");
        },
      );

      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        print("Rasm va caption muvaffaqiyatli yuborildi!");
      } else {
        print("Xatolik yuz berdi: ${response.statusCode} - ${response.body}");
        throw Exception("Telegramga yuborishda xatolik");
      }
    } catch (e) {
      print("Xatolik: $e");
      rethrow; // Xatoni yuqoriga uzatish
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("To‘lov"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hisob raqamga pul o‘tkazing va chekni yuklang",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "💳 Karta: 8600 **** **** 1234\n"
                "👤 Qabul qiluvchi: Ovchi Market",
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: receiptImage == null
                    ? const Center(child: Text("📷 Chek rasmini tanlang"))
                    : Image.file(receiptImage!, fit: BoxFit.cover),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: receiptImage == null || isLoading
                    ? null
                    : () async {
                        setState(() => isLoading = true);

                        // Telegram caption matni
                        String productsText = "";
                        for (int i = 0; i < cart.cartItemsList.length; i++) {
                          final item = cart.cartItemsList[i];
                          final product = cart.productsList[i];
                          productsText +=
                              "• ${product.nameProduct} x${item.quantity} = ${product.new_price_Product * item.quantity} UZS\n";
                        }

                        String caption =
                            """
🛒 YANGI TO‘LOV

👤 Ism: ${user.nameOfUser}
📞 Telefon: ${user.phoneNumberOfUser}
🏠 Manzil: ${user.addressOfUser}

💰 Summa: ${cart.totalCost} UZS

📦 Mahsulotlar:
$productsText

🕒 Sana: ${DateTime.now()}
""";

                        try {
                          // Telegramga yuborish
                          await sendToTelegram(
                            image: receiptImage!,
                            caption: caption,
                          );

                          // Muvaffaqiyatli yuborilganda page o'zgartirish
                          if (mounted) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const OrdersPage(),
                              ),
                            );
                          }
                        } catch (e) {
                          // Xatolik bo'lsa foydalanuvchiga alert
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Xatolik yuz berdi: $e")),
                            );
                          }
                        } finally {
                          if (mounted) setState(() => isLoading = false);
                        }
                      },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("To‘lovni yuborish"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
