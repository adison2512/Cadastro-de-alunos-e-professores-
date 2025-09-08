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
    res.status(400).json({ error: 'Email jÃ¡ existe ou dados invÃ¡lidos.' });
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
    res.status(404).json({ error: 'Professor nÃ£o encontrado.' });
  }
};

exports.excluirProfessor = async (req, res) => {
  const { id } = req.params;
  try {
    await prisma.professor.delete({ where: { id: parseInt(id) } });
    res.json({ mensagem: 'Professor excluÃ­do com sucesso.' });
  } catch (error) {
    res.status(404).json({ error: 'Professor nÃ£o encontrado.' });
  }
};

// Mesma lógica para professores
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

app.delete('/professores/:id', (req, res) => {
  const id = Number(req.params.id);
  professores = professores.filter(p => p.id !== id);
  res.json({ message: 'Professor excluído!' });
});