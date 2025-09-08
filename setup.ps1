# setup.ps1
$ErrorActionPreference = "Stop"

Write-Host "=== Criando estrutura do projeto ==="

New-Item -ItemType Directory -Force -Path controllers, routes, prisma, public | Out-Null

if (-not (Test-Path package.json)) {
  npm init -y | Out-Null
}
npm set-script start "node server.js" | Out-Null
npm set-script dev "nodemon server.js" | Out-Null

npm install express prisma @prisma/client pg | Out-Null
npm install --save-dev nodemon | Out-Null

@'
const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

// Middlewares
app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(express.static('public'));

// Rotas
const alunoRoutes = require('./routes/alunoRoutes');
const professorRoutes = require('./routes/professorRoutes');

app.use('/alunos', alunoRoutes);
app.use('/professores', professorRoutes);

app.get('/', (req, res) => res.send('API Cadastro Escolar funcionando!'));

app.listen(port, () => console.log(`Servidor rodando em http://localhost:${port}`));
'@ | Out-File -FilePath server.js -Encoding utf8

# controllers/alunoController.js
@'
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

exports.listarAlunos = async (req, res) => {
  const alunos = await prisma.aluno.findMany();
  res.json(alunos);
};

exports.cadastrarAluno = async (req, res) => {
  const { nome, email, idade } = req.body;
  try {
    const aluno = await prisma.aluno.create({
      data: { nome, email, idade: parseInt(idade) }
    });
    res.json(aluno);
  } catch (error) {
    res.status(400).json({ error: 'Email já existe ou dados inválidos.' });
  }
};

exports.atualizarAluno = async (req, res) => {
  const { id } = req.params;
  const { nome, email } = req.body;
  try {
    const aluno = await prisma.aluno.update({
      where: { id: parseInt(id) },
      data: { nome, email }
    });
    res.json(aluno);
  } catch (error) {
    res.status(404).json({ error: 'Aluno não encontrado.' });
  }
};

exports.excluirAluno = async (req, res) => {
  const { id } = req.params;
  try {
    await prisma.aluno.delete({ where: { id: parseInt(id) } });
    res.json({ mensagem: 'Aluno excluído com sucesso.' });
  } catch (error) {
    res.status(404).json({ error: 'Aluno não encontrado.' });
  }
};
'@ | Out-File -FilePath controllers/alunoController.js -Encoding utf8

# controllers/professorController.js
@'
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

exports.listarProfessores = async (req, res) => {
  const professores = await prisma.professor.findMany();
  res.json(professores);
};

exports.cadastrarProfessor = async (req, res) => {
  const { nome, email, idade } = req.body;
  try {
    const professor = await prisma.professor.create({
      data: { nome, email, idade: parseInt(idade) }
    });
    res.json(professor);
  } catch (error) {
    res.status(400).json({ error: 'Email já existe ou dados inválidos.' });
  }
};

exports.atualizarProfessor = async (req, res) => {
  const { id } = req.params;
  const { nome, email } = req.body;
  try {
    const professor = await prisma.professor.update({
      where: { id: parseInt(id) },
      data: { nome, email }
    });
    res.json(professor);
  } catch (error) {
    res.status(404).json({ error: 'Professor não encontrado.' });
  }
};

exports.excluirProfessor = async (req, res) => {
  const { id } = req.params;
  try {
    await prisma.professor.delete({ where: { id: parseInt(id) } });
    res.json({ mensagem: 'Professor excluído com sucesso.' });
  } catch (error) {
    res.status(404).json({ error: 'Professor não encontrado.' });
  }
};
'@ | Out-File -FilePath controllers/professorController.js -Encoding utf8

# routes files
@'
const express = require('express');
const router = express.Router();
const alunoController = require('../controllers/alunoController');

router.get('/', alunoController.listarAlunos);
router.post('/', alunoController.cadastrarAluno);
router.put('/:id', alunoController.atualizarAluno);
router.delete('/:id', alunoController.excluirAluno);

module.exports = router;
'@ | Out-File -FilePath routes/alunoRoutes.js -Encoding utf8

@'
const express = require('express');
const router = express.Router();
const professorController = require('../controllers/professorController');

router.get('/', professorController.listarProfessores);
router.post('/', professorController.cadastrarProfessor);
router.put('/:id', professorController.atualizarProfessor);
router.delete('/:id', professorController.excluirProfessor);

module.exports = router;
'@ | Out-File -FilePath routes/professorRoutes.js -Encoding utf8

# prisma/schema.prisma
@'
generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

model Aluno {
  id    Int    @id @default(autoincrement())
  nome  String
  email String @unique
  idade Int
}

model Professor {
  id    Int    @id @default(autoincrement())
  nome  String
  email String @unique
  idade Int
}
'@ | Out-File -FilePath prisma/schema.prisma -Encoding utf8

# .env.example
@'
# Copie para ".env" e edite a string abaixo:
DATABASE_URL="postgresql://postgres:senha@localhost:5432/cadastro_escolar"
'@ | Out-File -FilePath .env.example -Encoding utf8

# public/index.html (mesmo do script bash)
@'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8" />
  <title>Cadastro Escolar - Teste</title>
</head>
<body>
  <h1>Cadastro de Alunos</h1>
  <form id="formAluno">
    <input type="text" name="nome" placeholder="Nome" required />
    <input type="email" name="email" placeholder="Email" required />
    <input type="number" name="idade" placeholder="Idade" required />
    <button type="submit">Cadastrar Aluno</button>
  </form>

  <h1>Cadastro de Professores</h1>
  <form id="formProfessor">
    <input type="text" name="nome" placeholder="Nome" required />
    <input type="email" name="email" placeholder="Email" required />
    <input type="number" name="idade" placeholder="Idade" required />
    <button type="submit">Cadastrar Professor</button>
  </form>

  <h2>Alunos Cadastrados</h2>
  <ul id="listaAlunos"></ul>

  <h2>Professores Cadastrados</h2>
  <ul id="listaProfessores"></ul>

  <script>
    const formAluno = document.getElementById('formAluno');
    const formProfessor = document.getElementById('formProfessor');
    const listaAlunos = document.getElementById('listaAlunos');
    const listaProfessores = document.getElementById('listaProfessores');

    async function atualizarListas() {
      try {
        const alunos = await fetch('/alunos').then(r => r.json());
        listaAlunos.innerHTML = '';
        alunos.forEach(a => {
          const li = document.createElement('li');
          li.textContent = `${a.id} - ${a.nome} (${a.email}) - ${a.idade} anos`;
          listaAlunos.appendChild(li);
        });

        const professores = await fetch('/professores').then(r => r.json());
        listaProfessores.innerHTML = '';
        professores.forEach(p => {
          const li = document.createElement('li');
          li.textContent = `${p.id} - ${p.nome} (${p.email}) - ${p.idade} anos`;
          listaProfessores.appendChild(li);
        });
      } catch (err) {
        console.error('Erro ao buscar listas:', err);
      }
    }

    formAluno.addEventListener('submit', async (e) => {
      e.preventDefault();
      const formData = new URLSearchParams(new FormData(formAluno));
      await fetch('/alunos', { method: 'POST', body: formData });
      formAluno.reset();
      atualizarListas();
    });

    formProfessor.addEventListener('submit', async (e) => {
      e.preventDefault();
      const formData = new URLSearchParams(new FormData(formProfessor));
      await fetch('/professores', { method: 'POST', body: formData });
      formProfessor.reset();
      atualizarListas();
    });

    atualizarListas();
  </script>
</body>
</html>
'@ | Out-File -FilePath public/index.html -Encoding utf8

# .gitignore
@'
node_modules/
.env
.env.local
.DS_Store
'@ | Out-File -FilePath .gitignore -Encoding utf8

# README
@'
# Cadastro Escolar (Node + Express + PostgreSQL + Prisma)

1. Copie `.env.example` para `.env` e edite `DATABASE_URL`.
2. Crie o banco no PostgreSQL (ex: CREATE DATABASE cadastro_escolar;)
3. Rode migração:
   npx prisma migrate dev --name init
4. Gere client (se necessário):
   npx prisma generate
5. Rode o servidor:
   npm run dev
'@ | Out-File -FilePath README.md -Encoding utf8

Write-Host "=== Estrutura criada com sucesso! Edite .env antes de rodar migrações ==="
