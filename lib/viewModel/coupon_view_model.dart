import 'package:cloud_firestore/cloud_firestore.dart';

class CouponViewModel {
  Future<void> addNewCoupon({
    required Map<String, dynamic> couponDataMap,
  }) async {
    await FirebaseFirestore.instance.collection("coupons").add(couponDataMap);
  }

  Future<void> updateCoupon({
    required String docId,
    required Map<String, dynamic> couponDataMap,
  }) async {
    await FirebaseFirestore.instance
        .collection("coupons")
        .doc(docId)
        .update(couponDataMap);
  }

  Future<void> deleteCoupon({required String docId}) async {
    await FirebaseFirestore.instance.collection("coupons").doc(docId).delete();
  }

  Stream<QuerySnapshot> fetchCoupons() {
    return FirebaseFirestore.instance.collection("coupons").snapshots();
  }
}
