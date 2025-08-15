
void _login() async {
  if (_formKey.currentState!.validate()) {
    try {
      print("🔄 Tentative de connexion avec email: ${_emailController.text.trim()}");

      final userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final user = userCredential.user;

      if (user != null) {
        print("✅ Connexion réussie avec UID: ${user.uid}");

        // Récupération du tenant_id dans Firestore
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        if (doc.exists) {
          final tenantId = doc.data()?['tenant_id'];
          print("✅ tenant_id récupéré: $tenantId");

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Connexion réussie – Client ID : $tenantId")),
          );
        } else {
          print("❌ Document introuvable pour cet utilisateur");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Client introuvable")),
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Erreur de connexion';
      if (e.code == 'user-not-found') {
        errorMessage = 'Utilisateur introuvable';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Mot de passe incorrect';
      }
      print("❌ Erreur FirebaseAuth: $errorMessage");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
    } catch (e) {
      print("❌ Erreur inattendue: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Une erreur s'est produite.")), 
      );
    }
  }
}

