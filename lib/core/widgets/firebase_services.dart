import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:movies_app/features/models/user_model.dart';

class FirebaseServices {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static CollectionReference<UserModel> getCollection() => _firestore
      .collection('users')
      .withConverter<UserModel>(
        fromFirestore: (snapshot, _) {
          final data = snapshot.data();
          if (data == null) {
            return UserModel(
              id: snapshot.id,
              name: '',
              email: '',
              phone: '',
            );
          }
          return UserModel.fromJson(data);
        },
        toFirestore: (user, _) => user.toJson(),
      );

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    int avatarId = 1,
  }) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    UserModel user = UserModel(
      id: credential.user!.uid,
      name: name,
      email: email.trim(),
      phone: phone ?? '',
      avatarId: avatarId,
      history: const [],
      watchlist: const [],
    );

    await getCollection().doc(credential.user!.uid).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'missing-user',
        message: 'Could not load the authenticated user.',
      );
    }

    final docRef = _firestore.collection('users').doc(user.uid);
    final docSnapshot = await docRef.get();

    if (docSnapshot.exists && docSnapshot.data() != null) {
      return UserModel.fromJson(docSnapshot.data()!);
    }
    final newUser = UserModel(
      id: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? email.trim(),
      phone: user.phoneNumber ?? '',
    );
    await getCollection().doc(user.uid).set(newUser);
    return newUser;
  }

  static Future<void> forgetPassword({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  static Stream<DocumentSnapshot<Map<String, dynamic>>> getUserStream() {
    final uid = _auth.currentUser?.uid;
    return _firestore.collection('users').doc(uid).snapshots();
  }

  static Future<void> toggleWatchlist(Map<String, dynamic> movieData) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final userDoc = _firestore.collection('users').doc(uid);
    final doc = await userDoc.get();
    List watchlist = List.from(doc.data()?['watchlist'] ?? []);

    bool exists = watchlist.any((m) => m is Map && m['id'] == movieData['id']);

    if (exists) {
      watchlist.removeWhere((m) => m is Map && m['id'] == movieData['id']);
    } else {
      watchlist.add({
        'id': movieData['id'],
        'title': movieData['title'],
        'poster': movieData['poster'] ?? movieData['posterUrl'] ?? '',
        'rating': movieData['rating'] ?? '0.0',
      });
    }

    await userDoc.update({'watchlist': watchlist});
  }

  static Future<void> addToHistory(Map<String, dynamic> movieData) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final userDoc = _firestore.collection('users').doc(uid);
    final doc = await userDoc.get();
    List history = List.from(doc.data()?['history'] ?? []);

    history.removeWhere((m) => m is Map && m['id'] == movieData['id']);
    history.insert(0, {
      'id': movieData['id'],
      'title': movieData['title'],
      'poster': movieData['poster'] ?? movieData['posterUrl'] ?? '',
      'rating': movieData['rating'] ?? '0.0',
    });

    await userDoc.update({'history': history});
  }

  static Future<void> updateProfile({
    required String name,
    required String phone,
    required int avatarId,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    await _firestore.collection('users').doc(uid).update({
      'name': name,
      'phone': phone,
      'avatarId': avatarId,
    });
  }

  static Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;

    await _firestore.collection('users').doc(user.uid).delete();
    await user.delete();
  }
}