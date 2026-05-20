import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';
import 'tela_perfil.dart';
import 'tela_configuracoes.dart';
import 'tela_favoritos.dart';
import 'tela_mensagens.dart';

// StatelessWidget: não precisa mais de setState pois a navegação
// é gerenciada pelo próprio Navigator do Flutter
class TelaHome extends StatelessWidget {
  const TelaHome({super.key});

  // Método auxiliar para abrir o modal de notificações
  void _abrirModalNotificacoes(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 260,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notificações recentes',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text('• Você recebeu uma nova mensagem.'),
              const SizedBox(height: 6),
              const Text('• Seu perfil foi atualizado com sucesso.'),
              const SizedBox(height: 6),
              const Text('• Novo conteúdo disponível nos favoritos.'),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Fechar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Meu App de Ícones'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),

            // Card 1 — navega para a tela de Perfil
            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil',
              descricao: 'Veja e edite as informações da sua conta.',
              textoBotao: 'Acessar perfil',
              cor: Colors.blue,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TelaPerfil(),
                  ),
                );
              },
            ),

            // Card 2 — navega para a tela de Configurações
            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Ajuste as preferências do aplicativo.',
              textoBotao: 'Configurar',
              cor: Colors.green,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TelaConfiguracoes(),
                  ),
                );
              },
            ),

            // Card 3 — navega para a tela de Favoritos
            CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Acesse os itens que você marcou como favorito.',
              textoBotao: 'Ver favoritos',
              cor: Colors.red,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TelaFavoritos(),
                  ),
                );
              },
            ),

            // Card 4 — abre modal inferior com showModalBottomSheet
            CardIcone(
              icone: Icons.notifications,
              titulo: 'Notificações',
              descricao: 'Veja um resumo das suas notificações recentes.',
              textoBotao: 'Ver resumo',
              cor: Colors.orange,
              onPressed: () => _abrirModalNotificacoes(context),
            ),

            // Card 5 (desafio extra) — navega para a tela de Mensagens
            CardIcone(
              icone: Icons.message,
              titulo: 'Mensagens',
              descricao: 'Veja suas conversas e troque mensagens.',
              textoBotao: 'Abrir mensagens',
              cor: Colors.purple,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TelaMensagens(),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            const Text(
              'Jose Augusto Faria Barcelos',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),

      // FloatingActionButton (desafio extra) — abre o mesmo modal
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirModalNotificacoes(context),
        tooltip: 'Ver notificações',
        child: const Icon(Icons.notifications_active),
      ),
    );
  }
}
