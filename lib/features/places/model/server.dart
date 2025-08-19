import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:iti_flutter_projec/features/places/model/model.dart';

class FirebaseUploader {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> uploadHotelsToFirestore() async {
    // تهيئة Firebase
    await Firebase.initializeApp();

    // قراءة ملف JSON
    final String response = await rootBundle.loadString('assets/hotels.json');
    final List<dynamic> data = await json.decode(response);

    // تحويل البيانات إلى قائمة من كائنات Place
    List<Place> hotels = data.map((hotelJson) {
      return Place(
        id: hotelJson['id'],
        name: hotelJson['name'],
        address: hotelJson['address'],
        description: 'وصف الفندق', // يمكنك إضافة وصف من JSON إذا كان موجوداً
        imageUrl: hotelJson['imageUrl'],
        rating: 4.5, // يمكنك إضافة التقييم من JSON إذا كان موجوداً
        pricePerNight: 1000, // يمكنك إضافة السعر من JSON إذا كان موجوداً
        phone: hotelJson['phone'],
        email: hotelJson['email'],
        website: hotelJson['website'],
        stars: hotelJson['stars'],
      );
    }).toList();

    // رفع البيانات إلى Firestore
    try {
      final batch = _firestore.batch();

      for (var hotel in hotels) {
        final docRef = _firestore.collection('places').doc(hotel.id);
        batch.set(docRef, hotel.toFirestore());
      }

      await batch.commit();
      print('تم رفع ${hotels.length} فندق بنجاح إلى Firestore');
    } catch (e) {
      print('حدث خطأ أثناء رفع البيانات: $e');
    }
  }
}
