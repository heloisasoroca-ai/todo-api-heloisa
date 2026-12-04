# API de Tarefas

**Aluno(a):** Heloisa Gigliott Soroca

API de gestão de tarefas feita com Node.js, Express e MySQL, no padrão MVC.

## Como rodar

1. `npm install`
2. Copie o arquivo `.env.example` para `.env` e coloque a senha do seu MySQL.
3. No MySQL Workbench, abra e rode o arquivo `src/database/todo.sql` (raio ⚡).
4. `npm run dev` → o terminal mostra `Conectado ao MySQL!`.
5. Para conferir a API, em outro terminal: `npm run conferir`.

## Endpoints

| Método | Rota | O que faz | Status de sucesso |
|---|---|---|:---:|
| GET | /tarefas | Lista todas as tarefas | 200 |
| GET | /tarefas/:id | Busca uma tarefa pelo ID | 200 |
| POST | /tarefas | Cadastra uma nova tarefa | 201 |
| PUT | /tarefas/:id | Atualiza todos os dados de uma tarefa | 200 |
| PATCH | /tarefas/:id | Atualiza parcialmente os dados de uma tarefa | 200 |
| DELETE | /tarefas/:id | Apaga uma tarefa pelo ID | 204 |
| GET | /categorias | Lista todas as categorias | 200 |
| GET | /categorias/:id | Busca uma categoria pelo ID | 200 |
| POST | /categorias | Cadastra uma nova categoria | 201 |
| PUT | /categorias/:id | Atualiza o nome de uma categoria | 200 |
| PATCH | /categorias/:id | Atualiza parcialmente uma categoria | 200 |
| DELETE | /categorias/:id | Apaga uma categoria pelo ID | 204 |

## Diagrama de classes

![Diagrama de classes](https://github.com/heloisasoroca-ai/todo-api-heloisa/blob/main/docs/diagrama-classes.png)

---

# Acompanhamento do projeto

**Quadro usado:** GitHub Projects 

## Sprint 1 — Tarefas

**Quadro no início:**

![Quadro no início do Sprint 1](https://github.com/heloisasoroca-ai/todo-api-heloisa/blob/main/docs/sprint1-inicio.png)

**Quadro no fim:**

![Quadro no fim do Sprint 1](docs/sprint1-fim.png)

**Placar do `npm run conferir`:** Sprint 1: 14 de 14 · Bônus: 2 de 5

## Sprint 2 — Categorias e relacionamento

**Quadro no início:**

![Quadro no início do Sprint 2](docs/sprint2-inicio.png)

**Quadro no fim:**

![Quadro no fim do Sprint 2](docs/sprint2-fim.png)

**Placar do `npm run conferir`:** Sprint 1: 14 de 14 · Sprint 2: 8 de 8 · Bônus: 5 de 5

## Reflexão final
- **O que aprendi:** Aprendi a estruturar uma API REST usando o padrão MVC (routes, controllers e services), conectar o Node.js com o banco de dados MySQL, relacionar tabelas com chave estrangeira e fazer consultas usando JOIN. Também entendi na prática como organizar as etapas de um projeto usando quadro Kanban e commits separados no GitHub.
- **O que foi mais difícil:** A parte mais desafiadora foi configurar o ambiente local (Node.js, permissões do terminal e conexão com o MySQL), além de lidar com os tratamentos de erros e chaves estrangeiras para retornar os status HTTP certos (como 400 e 409) sem quebrar a aplicação.
- **O que eu faria diferente:** Eu teria feito os commits separados logo após concluir cada história desde o início e tirado os prints do quadro Kanban no momento exato de cada etapa, para não acumular tudo para o final.