import 'package:flutter/material.dart';

void main() {
  runApp(const CurriculoApp());
}

class CurriculoApp extends StatelessWidget {
  const CurriculoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Currículo',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Luan Martini')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/luanzinho.jpeg")
            ),
            const SizedBox(height: 20),
            const Text(
              'Luan Carlos Martini',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Estudante de TI / Desenvolvedor Full Stack'),
            const SizedBox(height: 30),
            botao(context, 'Sobre Mim', SobrePage()),
            botao(context, 'Habilidades', HabilidadesPage()),
            botao(context, 'Experiência', ExperienciaPage()),
            botao(context, 'Projetos', ProjetosPage()),
            botao(context, 'Educação', EducacaoPage()),
            botao(context, 'Links', LinksPage()),
          ],
        ),
      ),
    );
  }

  Widget botao(BuildContext context, String texto, Widget pagina) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => pagina),
            );
          },
          child: Text(texto),
        ),
      ),
    );
  }
}

class SobrePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sobre Mim')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Estudante de Técnico em Informática para Internet pelo IFC Concórdia. Desnvolvedor Full Stack. Buscando primeira oportunidade na área de tecnologia.',
        ),
      ),
    );
  }
}

class HabilidadesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habilidades')),
      body: ListView(
        children: [
          ListTile(
            leading: Image.asset('assets/images/flutter.png', width: 30),
            title: Text('Flutter'),
          ),
          ListTile(
            leading: Image.asset('assets/images/dart.png', width: 30),
            title: Text('Dart'),
          ),
          ListTile(
            leading: Image.asset('assets/images/github.png', width: 30),
            title: Text('Git e GitHub'),
          ),
          ListTile(
            leading: Image.asset('assets/images/html.png', width: 30),
            title: Text('HTML, CSS e JavaScript'),
          ),
          ListTile(
            title: Text('Lógica de Programação'),
          ),
        ],
      ),
    );
  }
}

class ExperienciaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Experiência')),
      body: ListView(
        children: [
          ListTile(
            leading: Image.asset('assets/images/jbs.png', width: 40),
            title: Text('Menor Aprendiz - JBS'),
            subtitle: Text('''Seara - SC | Out 2022 - Jan 2024
- Auxílio em rotinas administrativas
- Organização de documentos
- Trabalho em equipe
- Responsabilidade com prazos e tarefas'''),
          ),
        ],
      ),
    );
  }
}

class ProjetosPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projetos')),
      body: ListView(
        children: [
          ListTile(
            title: Text('SEPE 2024 - APRIMORAMENTO DE INTELIGÊNCIAS ARTIFICIAIS COM LANGCHAIN'),
            
          ),
          ListTile(
            title: Text('SEPE 2025 - XADREZ: ONDE O JOGO ENCONTRA A MENTE.'),
            
          ),
        ],
      ),
    );
  }
}

class EducacaoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Educação')),
      body: ListView(
        children: [
          ListTile(
            leading: Image.asset('assets/images/ifc.png', width: 40),
            title: Text('Técnico em Informática para Internet'),
            subtitle: Text('IFC Concórdia | 2024 - 2026'),
          ),
        ],
      ),
    );
  }
}

class LinksPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Links')),
      body: ListView(
        children: [
          ListTile(
            title: Text('GitHub'),
            subtitle: Text('github.com/LuanMartini'),
          ),
          ListTile(
            title: Text('LinkedIn'),
            subtitle: Text('linkedin.com/in/luan-carlos-martini-36bb493a5'),
          ),
        ],
      ),
    );
  }
}
