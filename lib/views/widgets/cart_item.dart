import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ovchi/viewModel/common_view_model.dart';
import '../../models/cart_model.dart';
import '../../providers/cart_provider.dart';

class CartItem extends StatefulWidget {
  final Uint8List imageBytes;
  final String nameProduct;
  final String productID;
  final int new_price_Product;
  final int old_price_Product;
  final int maxQuantity;
  final int chosenQuantity;

  const CartItem({
    super.key,
    required this.imageBytes,
    required this.nameProduct,
    required this.productID,
    required this.new_price_Product,
    required this.old_price_Product,
    required this.maxQuantity,
    required this.chosenQuantity,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int quantityCount = 1;
  CommonViewModel commonViewModel = CommonViewModel();

  @override
  void initState() {
    super.initState();
    quantityCount = widget.chosenQuantity;
  }

  void incrementQuantity(int maxQuantity) {
    if (quantityCount >= maxQuantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Maximum Quantity. Limit Reached.")),
      );
      return;
    } else {
      Provider.of<CartProvider>(context, listen: false).addItemDataToCart(
        CartModel(productID: widget.productID, quantity: quantityCount),
      );
      setState(() {
        quantityCount++;
      });
    }
  }

  void decrementQuantity() {
    if (quantityCount > 1) {
      Provider.of<CartProvider>(
        context,
        listen: false,
      ).decreaseQuantityCount(widget.productID);
      setState(() {
        quantityCount--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 81,
                  width: 81,
                  child: Image.memory(widget.imageBytes, fit: BoxFit.cover),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.nameProduct,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Text(
                              "${widget.old_price_Product} UZS",
                              style: const TextStyle(
                                fontSize: 14,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "${widget.new_price_Product} UZS",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                "${commonViewModel.getDiscountPercentage(widget.old_price_Product, widget.new_price_Product)}%",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Provider.of<CartProvider>(
                      context,
                      listen: false,
                    ).deleteItemFromCart(widget.productID);
                  },
                  icon: Icon(Icons.delete, color: Colors.red.shade400),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  "Soni:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade300,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      incrementQuantity(widget.maxQuantity);
                    },
                    icon: const Icon(Icons.add, size: 18),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "$quantityCount",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade300,
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      decrementQuantity();
                    },
                    icon: const Icon(Icons.remove, size: 18),
                  ),
                ),
                const Spacer(),
                const Text(
                  "Jami:",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 8),
                Text(
                  "${widget.new_price_Product * quantityCount} UZS",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
