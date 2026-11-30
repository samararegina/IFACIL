# Telas do Aluno

```
lib/
├── core/                      ← coisas usadas no app todo
│   ├── constants/app_assets.dart   caminhos das imagens
│   ├── theme/app_colors.dart       cores oficiais do IFMA
│   ├── theme/app_raio.dart         arredondamento único (10) do app
│   ├── theme/app_theme.dart        tema (AppBar, Card, botões, campos...)
│   └── utils/                      avisos (SnackBar) e validadores
│
└── Aluno/
    ├── aluno_routes.dart      ← todas as rotas/telas do aluno
    ├── data/dados_mock.dart   ← dados de exemplo (trocar pelo back-end)
    ├── models/                ← classes de dados (Questao, Topico...)
    ├── widgets/               ← widgets usados em VÁRIAS telas do aluno
    └── screens/               ← uma pasta por tela
        ├── auth/              entrar e cadastro
        ├── shell/             barra de navegação + menu lateral
        ├── home/              início (dashboard)
        ├── questoes/          lista de tópicos + feed de questões
        ├── materiais/
        ├── simulados/         escolha + simulado em andamento
        ├── ranking/
        └── perfil/
```

Cada pasta de tela pode ter uma subpasta `widgets/` com os widgets que só
ela usa. Se um widget passar a ser usado em outra tela, mova-o para
`Aluno/widgets/`.

## Navegação

- `entrar` → `home` (o login limpa a pilha).
- `home` é o `AlunoShell` (`screens/shell/`): uma `NavigationBar` do
  Material 3 com 5 botões — Início, Questões, Simulados, Materiais e Menu.
  Os nomes ficam sempre visíveis; o item selecionado fica verde, em
  negrito e com um traço verde em cima (estilo definido no tema).
- O botão **Menu** abre o `AlunoMenuLateral` (pela direita) com Ranking,
  Meu perfil e Ajuda. "Sair do aplicativo" fica fixo no fim do menu.
- Para trocar de aba de dentro de uma tela:
  `AlunoShell.irPara(context, AbaAluno.questoes);`
- Telas abertas por cima das abas (com botão voltar): feed de questões,
  simulado em andamento, ranking e perfil.
- Fora do Início, o "voltar" do celular volta para o Início.

## Responsividade

- `ResponsiveBody` limita a largura do conteúdo a 640 px em tablet/web.
- `GradeResponsiva` escolhe sozinha o número de colunas.
- Login e cadastro ficam centralizados com largura máxima de 420 px.

## Arredondamento

Use sempre `AppRaio.borda` (em `borderRadius:`) ou `AppRaio.forma`
(em `shape:`). Nunca escreva `BorderRadius.circular(...)` direto na tela.
O tema já aplica esse valor em cards, botões, campos, chips, diálogos,
SnackBar, menu lateral e no indicador da barra de navegação.
