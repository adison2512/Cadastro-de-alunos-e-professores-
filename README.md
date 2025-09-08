# Cadastro Escolar (Node + Express + PostgreSQL + Prisma)

1. Copie `.env.example` para `.env` e edite `DATABASE_URL`.
2. Crie o banco no PostgreSQL (ex: CREATE DATABASE cadastro_escolar;)
3. Rode migraÃ§Ã£o:
   npx prisma migrate dev --name init
4. Gere client (se necessÃ¡rio):
   npx prisma generate
5. Rode o servidor:
   npm run dev
