import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/models/user_model.dart';

class FirebaseServices {
  static CollectionReference<UserModel> getCollection() => FirebaseFirestore
      .instance
      .collection('users')
      .withConverter(
        fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
        toFirestore: (user, _) => user.toJson(),
      );

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    CollectionReference<UserModel> usersCollection = getCollection();
    UserModel user = UserModel(id: credential.user!.uid, name: name, email: email, phone: phone);
   await usersCollection.doc(credential.user!.uid).set(user);
   return user;
  }
  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    credential.user!.uid;
    CollectionReference<UserModel> usersCollection = getCollection();
      DocumentSnapshot<UserModel> userDoc = await usersCollection.doc(credential.user!.uid).get();
      return userDoc.data()!;
  }
  static Future<void> forgetPassword({
    required String email,
  }) async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }
  }