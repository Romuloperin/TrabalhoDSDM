import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu Portifolio',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu Portifolio')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('images/foto_perfil.png'),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: 220,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TelaExperiencias(),
                        ),
                      );
                    },
                    child: const Text('Experiencia'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 220,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TelaProjetos(),
                        ),
                      );
                    },
                    child: const Text('Projetos'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 220,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TelaEscolaridade(),
                        ),
                      );
                    },
                    child: const Text('Escolaridade'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Experiencia {
  final String anoInicio;
  final String anoFim;
  final String empresa;

  Experiencia({
    required this.anoInicio,
    required this.anoFim,
    required this.empresa,
  });
}

class TelaExperiencias extends StatefulWidget {
  const TelaExperiencias({super.key});

  @override
  State<TelaExperiencias> createState() => _TelaExperienciasState();
}

class _TelaExperienciasState extends State<TelaExperiencias> {
  final List<Experiencia> experiencias = [];

  Future<void> _abrirCadastro() async {
    final novaExperiencia = await Navigator.push<Experiencia>(
      context,
      MaterialPageRoute(builder: (_) => const TelaCadastroExperiencia()),
    );

    if (novaExperiencia != null) {
      setState(() {
        experiencias.add(novaExperiencia);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Experiencia')),
      body: experiencias.isEmpty
          ? const Center(child: Text('Nenhuma experiencia cadastrada.'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: experiencias.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final experiencia = experiencias[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.work),
                    title: Text(experiencia.empresa),
                    subtitle: Text(
                      'Inicio: ${experiencia.anoInicio} | Fim: ${experiencia.anoFim}',
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirCadastro,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TelaCadastroExperiencia extends StatefulWidget {
  const TelaCadastroExperiencia({super.key});

  @override
  State<TelaCadastroExperiencia> createState() => _TelaCadastroExperienciaState();
}

class _TelaCadastroExperienciaState extends State<TelaCadastroExperiencia> {
  final TextEditingController anoInicioController = TextEditingController();
  final TextEditingController anoFimController = TextEditingController();
  final TextEditingController empresaController = TextEditingController();

  @override
  void dispose() {
    anoInicioController.dispose();
    anoFimController.dispose();
    empresaController.dispose();
    super.dispose();
  }

  void _salvar() {
    final anoInicio = anoInicioController.text.trim();
    final anoFim = anoFimController.text.trim();
    final empresa = empresaController.text.trim();

    if (anoInicio.isEmpty || anoFim.isEmpty || empresa.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preencha todos os campos.')));
      return;
    }

    Navigator.pop(
      context,
      Experiencia(anoInicio: anoInicio, anoFim: anoFim, empresa: empresa),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Experiencia')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: anoInicioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Ano de comeco'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: anoFimController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Ano de fim'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: empresaController,
              decoration: const InputDecoration(labelText: 'Empresa'),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _salvar,
                child: const Text('Salvar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaProjetos extends StatefulWidget {
  const TelaProjetos({super.key});

  @override
  State<TelaProjetos> createState() => _TelaProjetosState();
}

class _TelaProjetosState extends State<TelaProjetos> {
  final List<String> projetos = [];

  Future<void> _cadastrarProjeto() async {
    final projeto = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const TelaCadastroProjeto()),
    );

    if (projeto != null) {
      setState(() {
        projetos.add(projeto);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projetos')),
      body: projetos.isEmpty
          ? const Center(child: Text('Nenhum projeto cadastrado.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: projetos.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.folder),
                    title: Text(projetos[index]),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _cadastrarProjeto,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class TelaCadastroProjeto extends StatefulWidget {
  const TelaCadastroProjeto({super.key});

  @override
  State<TelaCadastroProjeto> createState() => _TelaCadastroProjetoState();
}

class _TelaCadastroProjetoState extends State<TelaCadastroProjeto> {
  final TextEditingController projetoController = TextEditingController();

  @override
  void dispose() {
    projetoController.dispose();
    super.dispose();
  }

  void _salvar() {
    final texto = projetoController.text.trim();
    if (texto.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Digite um projeto.')));
      return;
    }
    Navigator.pop(context, texto);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Projeto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: projetoController,
              decoration: const InputDecoration(
                labelText: 'O que tera no projeto',
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _salvar,
                child: const Text('Salvar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TelaEscolaridade extends StatelessWidget {
  const TelaEscolaridade({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escolaridade')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Escolas que eu estudei:\n'
          'Valentin Bernardi\n'
          'IFC Concordia atualmente no terceiro ano do ensino medio.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}