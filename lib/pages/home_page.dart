import 'package:cerradovivo/pages/clima_page.dart';
import 'package:cerradovivo/pages/especies_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/novo_avistamento_page.dart';
import 'package:cerradovivo/pages/meusavistamentos_page.dart';
import 'package:cerradovivo/pages/clima_page.dart';

class HomePage extends StatelessWidget {

    const HomePage({super.key});

    void _abrir(BuildContext context, Widget pagina){
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => pagina)
        );
    }

    @override
    Widget build(BuildContext context){
        return Scaffold(
            appBar: AppBar(title: const Text('Cerrado Vivo')),
            body: SafeArea(
                child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                            const SizedBox(height: 24),
                            const Icon(Icons.park, size:96, color: Color(0xFF6B8E23)),
                            const SizedBox(height: 16),
                            const Text("Meu Cerrado", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
                            const Row(children: [
                              Text("Cerrado, cerrado"),
                              Icon(Icons.back_hand_outlined),
                            ],),
                            const Spacer(),
                            FilledButton.icon(
                                onPressed: () => _abrir(context, const EspeciesPage()),
                                icon: const Icon(Icons.search),
                                label: const Text("Explorar espécies"),
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                                onPressed: () => _abrir(context, const NovoAvistamentoPage()),
                                icon: const Icon(Icons.add_location_alt),
                                label: const Text("Registrar avistamento"),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                                onPressed: () => _abrir(context, const MeusAvistamentosPage()),
                                icon: const Icon(Icons.list),
                                label: const Text("Meus avistamentos"),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                                onPressed: () => _abrir(context, const ClimaPage()),
                                icon: const Icon(Icons.cloud),
                                label: const Text("Clima"),
                            ),
                        ],
                    ),
                ),
            ),
        );
    }


}
