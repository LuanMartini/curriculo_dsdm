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
              backgroundImage: AssetImage("assets/images/luanzinho.jpeg"),
            ),
            const SizedBox(height: 20),
            const Text(
              'Luan Carlos Martini',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Estudante de TI / Desenvolvedor Full Stack'),
            const SizedBox(height: 30),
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



void adicionarItem({
  required BuildContext context,
  required Function(String) onAdd,
  String titulo = "Adicionar",
}) {
  TextEditingController controller = TextEditingController();

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(titulo),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(hintText: "Digite aqui"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancelar"),
        ),
        ElevatedButton(
          onPressed: () {
            if (controller.text.isNotEmpty) {
              onAdd(controller.text);
            }
            Navigator.pop(context);
          },
          child: const Text("Adicionar"),
        )
      ],
    ),
  );
}

class HabilidadesPage extends StatefulWidget {
  @override
  State<HabilidadesPage> createState() => _HabilidadesPageState();
}

class _HabilidadesPageState extends State<HabilidadesPage> {
  List<String> habilidades = [
    "Flutter",
    "Dart",
    "Git e GitHub",
    "HTML, CSS e JavaScript"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Habilidades')),
      body: ListView.builder(
        itemCount: habilidades.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.star),
            title: Text(habilidades[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          adicionarItem(
            context: context,
            titulo: "Nova habilidade",
            onAdd: (valor) {
              setState(() => habilidades.add(valor));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class ExperienciaPage extends StatefulWidget {
  @override
  State<ExperienciaPage> createState() => _ExperienciaPageState();
}

class _ExperienciaPageState extends State<ExperienciaPage> {
  List<String> experiencias = [
    "Menor Aprendiz - JBS\nSeara - SC"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Experiência')),
      body: ListView.builder(
        itemCount: experiencias.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.work),
            title: Text(experiencias[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          adicionarItem(
            context: context,
            titulo: "Nova experiência",
            onAdd: (valor) {
              setState(() => experiencias.add(valor));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class ProjetosPage extends StatefulWidget {
  @override
  State<ProjetosPage> createState() => _ProjetosPageState();
}

class _ProjetosPageState extends State<ProjetosPage> {
  List<String> projetos = [
    "SEPE 2024 - IA com LangChain",
    "SEPE 2025 - Xadrez"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projetos')),
      body: ListView.builder(
        itemCount: projetos.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.code),
            title: Text(projetos[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          adicionarItem(
            context: context,
            titulo: "Novo projeto",
            onAdd: (valor) {
              setState(() => projetos.add(valor));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class EducacaoPage extends StatefulWidget {
  @override
  State<EducacaoPage> createState() => _EducacaoPageState();
}

class _EducacaoPageState extends State<EducacaoPage> {
  List<String> educacoes = [
    "Técnico em Informática - IFC"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Educação')),
      body: ListView.builder(
        itemCount: educacoes.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.school),
            title: Text(educacoes[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          adicionarItem(
            context: context,
            titulo: "Nova educação",
            onAdd: (valor) {
              setState(() => educacoes.add(valor));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}



class LinksPage extends StatefulWidget {
  @override
  State<LinksPage> createState() => _LinksPageState();
}

class _LinksPageState extends State<LinksPage> {
  List<String> links = [
    "github.com/LuanMartini",
    "linkedin.com/in/luan"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Links')),
      body: ListView.builder(
        itemCount: links.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.link),
            title: Text(links[index]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          adicionarItem(
            context: context,
            titulo: "Novo link",
            onAdd: (valor) {
              setState(() => links.add(valor));
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}