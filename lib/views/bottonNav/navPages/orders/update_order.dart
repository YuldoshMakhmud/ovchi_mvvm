import 'package:flutter/material.dart';
import 'package:ovchi/models/order_model.dart';
import 'package:ovchi/viewModel/order_view_model.dart';
import 'package:ovchi/views/widgets/confirm_action_dialog.dart';

class UpdateOrder extends StatefulWidget {
  final OrderModel orderData;
  const UpdateOrder({super.key, required this.orderData});

  @override
  State<UpdateOrder> createState() => _UpdateOrderState();
}

class _UpdateOrderState extends State<UpdateOrder> {
  OrderViewModel orderViewModel = OrderViewModel();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        children: const [
          Icon(Icons.settings, color: Colors.blue),
          SizedBox(width: 8),
          Text("buyurtmani yangilash"),
        ],
      ),
      content: const Text("Quyidagi harakatlardan birini tanlang:"),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Yopish"),
        ),
        ElevatedButton.icon(
          icon: const Icon(Icons.cancel, color: Colors.white),
          label: const Text("Buyurtmani bekor qilish"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            Navigator.pop(context);

            showDialog(
              context: context,
              builder: (context) => ConfirmActionDialog(
                dialogBodyText:
                    "bekor qilinganda, buyurtmangizni qayta tiklay olmaysiz. Davom etmoqchimisiz?",
                onYesCallback: () async {
                  await orderViewModel.updateOrderStatus(
                    docId: widget.orderData.id_order,
                    orderData: {"status": "CANCELLED"},
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("buyurtma bekor qilindi.")),
                  );

                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                onNoCallback: () => Navigator.pop(context),
              ),
            );
          },
        ),
      ],
    );
  }
}
