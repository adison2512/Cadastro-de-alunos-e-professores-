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
    res.status(400).json({ error: 'Email jÃ¡ existe ou dados invÃ¡lidos.' });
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
    res.status(404).json({ error: 'Aluno nÃ£o encontrado.' });
  }
};

exports.excluirAluno = async (req, res) => {
  const { id } = req.params;
  try {
    await prisma.aluno.delete({ where: { id: parseInt(id) } });
    res.json({ mensagem: 'Aluno excluÃ­do com sucesso.' });
  } catch (error) {
    res.status(404).json({ error: 'Aluno nÃ£o encontrado.' });
  }
};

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

