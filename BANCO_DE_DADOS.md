# Banco de dados do IFácil (Firebase Realtime Database)

Este documento descreve o banco **como ele está hoje**, compartilhado entre o
**app do professor** e o **app do aluno**. O formato de `questoes/` e
`materiais/` é definido pelo app do professor; o app do aluno só lê.

## Visão geral

```
ifacil (raiz)
├── usuarios/{uid}     ← cadastro e desempenho de cada pessoa
├── ranking/{uid}      ← nome e pontos (lido por todos os logados)
├── questoes/{id}      ← questões (professor cadastra / seletivos)
└── materiais/{id}     ← materiais (professor cadastra)
```

`{uid}` é o id do usuário no Firebase Auth. `{id}` é a chave do `push()`.

A matéria é gravada no campo **`disciplina`**, com o nome escrito:
`"Matemática"` ou `"Português"`.

---

## `questoes/{id}` (grava: professor · lê: aluno)

| Campo                | Tipo            | Exemplo                          |
|----------------------|-----------------|----------------------------------|
| `disciplina`         | texto           | `"Matemática"`                   |
| `assunto`            | texto           | `"Porcentagem"`                  |
| `enunciado`          | texto           | `"Quanto é 10% de 20 reais?"`    |
| `alternativas`       | lista de textos | `["2", "3", "5", "9", "30"]`     |
| `indiceCorreta`      | número          | `0` (0 = A, 1 = B...)            |
| `explicacao`         | texto           | `""` (mostrada ao aluno depois de responder) |
| `nivel`              | texto           | `"medio"`                        |
| `status`             | texto           | `"aprovada"`, `"emRevisao"`...   |
| `autorId`            | texto           | uid do professor                 |
| `criadaEm`           | número          | timestamp                        |
| `exclusaoSolicitada` | true/false      | `false`                          |
| `motivoRecusa`       | texto           | `""`                             |

**O aluno só vê questões com `status: "aprovada"`.** Questões sem
`assunto` aparecem no grupo "Geral".

### Questões dos seletivos anteriores (para o futuro)

Entram no mesmo nó `questoes/`, no mesmo formato acima, com 3 campos a mais:

| Campo    | Tipo   | Exemplo                                  |
|----------|--------|------------------------------------------|
| `origem` | texto  | `"seletivo"`                             |
| `ano`    | número | `2023`                                   |
| `numero` | número | `12` (número da questão na prova)        |

O app do aluno mostra "Seletivo IFMA 2023 · Questão 12" em cima dessas
questões. Sem `assunto`, elas ficam agrupadas em "Seletivo IFMA 2023".
Lembre de gravar também `status: "aprovada"`.

---

## `materiais/{id}` (grava: professor · lê: aluno)

| Campo        | Tipo   | Exemplo                                       |
|--------------|--------|-----------------------------------------------|
| `titulo`     | texto  | `"Português Básico"`                          |
| `disciplina` | texto  | `"Português"`                                 |
| `descricao`  | texto  | `"Material de apoio para português básico"`   |
| `tipo`       | texto  | `"arquivo"` (ou `"video"`)                    |
| `url`        | texto  | link `https://...` (ex.: Google Drive)        |
| `videoUrl`   | texto  | opcional: link de um vídeo de apoio (ex.: YouTube) |
| `autorId`    | texto  | uid do professor                              |
| `autorNome`  | texto  | `"Claudio"`                                   |
| `data`       | número | timestamp (mais novos aparecem primeiro)      |

---

## `usuarios/{uid}`

```
usuarios/{uid}
├── nome, email, polo
├── tipo: "aluno" | "professor"
├── desempenho                      (app do aluno)
│   ├── questoesRespondidas, acertos, pontos
├── respostas/{idDaQuestao}         (app do aluno: 1ª resposta de cada questão)
│   ├── alternativa, acertou, respondidaEm
├── historicoRespostas/{id}         (app do aluno: gráfico, meta e missão)
│   ├── questaoId, materia, acertou, pontosGanhos, respondidaEm
├── materiaisLidos/{idDoMaterial}: timestamp       (materiais já abertos: aparecem como "Lido")
├── leituras/{AAAA-MM-DD}/{idDoMaterial}: timestamp   (materiais abertos no dia)
├── missoes/{AAAA-MM-DD}            (missão do dia concluída)
│   ├── pontos, concluidaEm
├── simulados/{id}                  (todos os simulados feitos)
│   ├── tipo ("real" | "personalizado"), acertos, total, pontosGanhos, feitoEm
├── ultimoSimulado                  (cópia do último, mostrado no Início)
└── simuladosPontuados/{AAAA-MM-DD}: true   (Simulado Real que já pontuou no dia)
```

### Pontuação

| Como                         | Pontos                  | Limite                         |
|------------------------------|-------------------------|--------------------------------|
| Acertar uma questão          | +5                      | só a 1ª resposta de cada questão |
| Concluir a missão do dia     | +20 (além dos acertos)  | 1 vez por dia                  |
| Simulado Real (30 questões: 15 + 15) | +5 por acerto | só o 1º Simulado Real do dia   |
| Simulado Personalizado       | 0 (é treino)            | —                              |

A missão do dia muda todo dia (a mesma para todos os alunos) e pode pedir
questões, materiais ou os dois. A lista fica em
`lib/Aluno/models/missao_do_dia.dart`.

## `ranking/{uid}` (grava: o próprio aluno · lê: todos os logados)

```
ranking/{uid}
├── nome
├── pontos                 (total)
└── semanas/{AAAA-MM-DD}   (pontos da semana; a chave é a segunda-feira)
```

Fica separado de `usuarios/` porque `usuarios/` só pode ser lido pelo
próprio dono.

---

## Regras de segurança

As regras publicadas estão em `database.rules.json` (publicadas no Console em 10/12/2026). Em relação às regras
que o grupo do professor criou, a única mudança é o bloco **`ranking`**
(sem ele, o app do aluno não consegue salvar as respostas).
