import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  ScrollController controller = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint("scrolling to top");
      controller.animateTo(
        controller.position.maxScrollExtent,
        duration: const Duration(seconds: 20),
        curve: Curves.linear,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF303880), Color(0xFF1E2560), Color(0xFF6A1FB5)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.65,
            child: ListView(
              controller: controller,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              children: const [
                SizedBox(height: 400),
                Text(
                  "Bienvenue à tous,",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                SizedBox(height: 30),
                Text(
                  "MONMEDIA",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 6),
                Text(
                  "Tout ce que j'aime !",
                  style: TextStyle(color: Colors.white, fontSize: 15, fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 12),
                Text(
                  "Monmedia réunit au même endroit tes médias préférés : presse en ligne, web TV, web radio, lives et créateurs.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 30),
                Text(
                  "MÉDIAS",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 6),
                Text(
                  "100% Émotion !",
                  style: TextStyle(color: Colors.white, fontSize: 15, fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 12),
                Text(
                  "Suis les chaînes que tu aimes, regarde les vidéos et les lives, lis les articles et abonne-toi à tes créateurs.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 12),
                Text(
                  "› CHAÎNES : Des médias et des créateurs à suivre, classés par centres d'intérêt ;",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 10),
                Text(
                  "› LIVES : Des directs et des événements à vivre en temps réel ;",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 10),
                Text(
                  "› ABONNEMENTS : Soutiens tes chaînes préférées et accède à leurs contenus exclusifs.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 30),
                Text(
                  "BLOWMUSIC",
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 6),
                Text(
                  "La musique, la radio et la télé en continu.",
                  style: TextStyle(color: Colors.white, fontSize: 15, fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 12),
                Text(
                  "› MUSIQUE : Écoute les sons, les shows et les playlists, même écran éteint ;",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 10),
                Text(
                  "› TÉLÉ : La programmation vidéo Blowmusic 24h/24 ;",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 10),
                Text(
                  "› DIRECTS : Retrouve les lives et les rendez-vous de la communauté.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 30),
                Text(
                  "› NOTIFICATIONS : Les opportunités selon tes centres d'intérêt.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 30),
                Text(
                  "Contacte-nous pour partager tes suggestions et expériences.",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
                SizedBox(height: 20),
                Text(
                  "MONMEDIA, TOUT CE QUE J'AIME !",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.1,
            child: const Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "monmedia.bj",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    Text(
                      "contact@monmedia.bj",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
