const express = require('express');
const app = express();
const port = 3000;

// Para processar formulários e JSON
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// Simulação de banco (em memória)
let alunos = [];
let professores = [];

// -------------------- ALUNOS -------------------- //

// Listar alunos
app.get('/alunos', (req, res) => {
  res.json(alunos);
});

// Cadastrar aluno
app.post('/alunos', (req, res) => {
  const { nome, email, idade } = req.body;
  const id = alunos.length + 1;
  alunos.push({ id, nome, email, idade });
  res.json({ message: 'Aluno cadastrado!' });
});

// Atualizar aluno
app.put('/alunos/:id', (req, res) => {
  const id = Number(req.params.id);
  const aluno = alunos.find(a => a.id === id);
  if (aluno) {
    const { nome, email, idade } = req.body;
    aluno.nome = nome;
    aluno.email = email;
    aluno.idade = idade;
    res.json(aluno);
  } else {
    res.status(404).json({ message: 'Aluno não encontrado' });
  }
});

// Excluir aluno
app.delete('/alunos/:id', (req, res) => {
  const id = Number(req.params.id);
  alunos = alunos.filter(a => a.id !== id);
  res.json({ message: 'Aluno excluído!' });
});

// -------------------- PROFESSORES -------------------- //

// Listar professores
app.get('/professores', (req, res) => {
  res.json(professores);
});

// Cadastrar professor
app.post('/professores', (req, res) => {
  const { nome, email, idade } = req.body;
  const id = professores.length + 1;
  professores.push({ id, nome, email, idade });
  res.json({ message: 'Professor cadastrado!' });
});

// Atualizar professor
app.put('/professores/:id', (req, res) => {
  const id = Number(req.params.id);
  const prof = professores.find(p => p.id === id);
  if (prof) {
    const { nome, email, idade } = req.body;
    prof.nome = nome;
    prof.email = email;
    prof.idade = idade;
    res.json(prof);
  } else {
    res.status(404).json({ message: 'Professor não encontrado' });
  }
});

// Excluir professor
app.delete('/professores/:id', (req, res) => {
  const id = Number(req.params.id);
  professores = professores.filter(p => p.id !== id);
  res.json({ message: 'Professor excluído!' });
});

// -------------------- FRONTEND -------------------- //
app.use(express.static('public'));

// Iniciar servidor
app.listen(port, () => {
  console.log(`Servidor rodando em http://localhost:${port}`);
});
