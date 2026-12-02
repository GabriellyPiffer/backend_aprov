-- CreateSchema
CREATE SCHEMA IF NOT EXISTS "public";

-- CreateTable
CREATE TABLE "agenda_tarefas" (
    "id" SERIAL NOT NULL,
    "titulo" TEXT NOT NULL,
    "data" TIMESTAMP(3) NOT NULL,
    "horario" TEXT NOT NULL,
    "materia" TEXT NOT NULL,
    "tipo" TEXT NOT NULL,
    "prioridade" TEXT NOT NULL,
    "concluida" BOOLEAN NOT NULL DEFAULT false,
    "usuarioId" INTEGER NOT NULL,

    CONSTRAINT "agenda_tarefas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tokens_recuperacao" (
    "id" SERIAL NOT NULL,
    "token" TEXT NOT NULL,
    "expiracao" TIMESTAMP(3) NOT NULL,
    "utilizado" BOOLEAN NOT NULL DEFAULT false,
    "usuarioId" INTEGER NOT NULL,

    CONSTRAINT "tokens_recuperacao_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "alternativa" (
    "id" SERIAL NOT NULL,
    "texto" TEXT NOT NULL,
    "correta" BOOLEAN NOT NULL,
    "ordem" TEXT NOT NULL,
    "questaoId" INTEGER NOT NULL,

    CONSTRAINT "alternativa_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "conteudo" (
    "id" SERIAL NOT NULL,
    "titulo" TEXT NOT NULL,
    "resumo" TEXT NOT NULL,
    "ordem" INTEGER NOT NULL,
    "dataCriacao" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "materiaId" INTEGER NOT NULL,
    "duracao" TEXT,
    "conteudo" TEXT,

    CONSTRAINT "conteudo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "progresso_conteudos" (
    "id" SERIAL NOT NULL,
    "usuarioId" INTEGER NOT NULL,
    "conteudoId" INTEGER NOT NULL,
    "concluido" BOOLEAN NOT NULL DEFAULT false,
    "dataConclusao" TIMESTAMP(3),

    CONSTRAINT "progresso_conteudos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "flashcard" (
    "id" SERIAL NOT NULL,
    "pergunta" TEXT NOT NULL,
    "resposta" TEXT NOT NULL,
    "ordem" INTEGER NOT NULL,
    "conteudoId" INTEGER NOT NULL,

    CONSTRAINT "flashcard_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "flashcardusuario" (
    "id" SERIAL NOT NULL,
    "dataRevisao" TIMESTAMP(3) NOT NULL,
    "nivelDominio" INTEGER NOT NULL,
    "usuarioId" INTEGER NOT NULL,
    "flashcardId" INTEGER NOT NULL,

    CONSTRAINT "flashcardusuario_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "materia" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "descricao" TEXT NOT NULL,

    CONSTRAINT "materia_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "questao" (
    "id" SERIAL NOT NULL,
    "enunciado" TEXT NOT NULL,
    "dificuldade" TEXT NOT NULL,
    "area" TEXT NOT NULL,
    "ano" TEXT NOT NULL,
    "conteudoId" INTEGER NOT NULL,

    CONSTRAINT "questao_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "resposta" (
    "id" SERIAL NOT NULL,
    "dataResposta" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "correta" BOOLEAN NOT NULL,
    "simuladoId" INTEGER NOT NULL,
    "questaoId" INTEGER NOT NULL,
    "alternativaId" INTEGER NOT NULL,

    CONSTRAINT "resposta_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "simulado" (
    "id" SERIAL NOT NULL,
    "dataRealizacao" TIMESTAMP(3) NOT NULL,
    "comTempo" BOOLEAN NOT NULL,
    "tempoTotalMin" INTEGER,
    "notaObjetiva" DOUBLE PRECISION,
    "notaTri" DOUBLE PRECISION,
    "usuarioId" INTEGER NOT NULL,

    CONSTRAINT "simulado_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "usuario" (
    "id" SERIAL NOT NULL,
    "nome" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "senha" TEXT NOT NULL,
    "tipo" TEXT NOT NULL DEFAULT 'ALUNO',
    "dataCadastro" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "usuario_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "agenda_tarefas_usuarioId_fkey" ON "agenda_tarefas"("usuarioId");

-- CreateIndex
CREATE UNIQUE INDEX "tokens_recuperacao_token_key" ON "tokens_recuperacao"("token");

-- CreateIndex
CREATE INDEX "tokens_recuperacao_usuarioId_fkey" ON "tokens_recuperacao"("usuarioId");

-- CreateIndex
CREATE INDEX "Alternativa_questaoId_fkey" ON "alternativa"("questaoId");

-- CreateIndex
CREATE INDEX "Conteudo_materiaId_fkey" ON "conteudo"("materiaId");

-- CreateIndex
CREATE INDEX "progresso_conteudos_usuarioId_idx" ON "progresso_conteudos"("usuarioId");

-- CreateIndex
CREATE INDEX "progresso_conteudos_conteudoId_idx" ON "progresso_conteudos"("conteudoId");

-- CreateIndex
CREATE UNIQUE INDEX "progresso_conteudos_usuarioId_conteudoId_key" ON "progresso_conteudos"("usuarioId", "conteudoId");

-- CreateIndex
CREATE INDEX "Flashcard_conteudoId_fkey" ON "flashcard"("conteudoId");

-- CreateIndex
CREATE INDEX "FlashcardUsuario_flashcardId_fkey" ON "flashcardusuario"("flashcardId");

-- CreateIndex
CREATE INDEX "FlashcardUsuario_usuarioId_fkey" ON "flashcardusuario"("usuarioId");

-- CreateIndex
CREATE INDEX "Questao_conteudoId_fkey" ON "questao"("conteudoId");

-- CreateIndex
CREATE INDEX "Resposta_alternativaId_fkey" ON "resposta"("alternativaId");

-- CreateIndex
CREATE INDEX "Resposta_questaoId_fkey" ON "resposta"("questaoId");

-- CreateIndex
CREATE INDEX "Resposta_simuladoId_fkey" ON "resposta"("simuladoId");

-- CreateIndex
CREATE INDEX "Simulado_usuarioId_fkey" ON "simulado"("usuarioId");

-- CreateIndex
CREATE UNIQUE INDEX "Usuario_email_key" ON "usuario"("email");

-- AddForeignKey
ALTER TABLE "alternativa" ADD CONSTRAINT "alternativa_questaoId_fkey" FOREIGN KEY ("questaoId") REFERENCES "questao"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "flashcard" ADD CONSTRAINT "flashcard_conteudoId_fkey" FOREIGN KEY ("conteudoId") REFERENCES "conteudo"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "questao" ADD CONSTRAINT "questao_conteudoId_fkey" FOREIGN KEY ("conteudoId") REFERENCES "conteudo"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
