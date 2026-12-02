const prisma = require("../data/prisma");

const listar = async (req, res) => {
    try {
        const usuarioId = Number(req.query.usuarioId);

        if (!Number.isInteger(usuarioId) || usuarioId <= 0) {
            return res.status(400).json({
                erro: "Informe um usuarioId válido."
            });
        }

        const progressos = await prisma.progressoConteudo.findMany({
            where: { usuarioId }
        });

        return res.status(200).json(progressos);
    } catch (erro) {
        console.error("Erro ao listar progresso:", erro);

        return res.status(500).json({
            erro: "Erro ao buscar o progresso."
        });
    }
};

const atualizar = async (req, res) => {
    try {
        const usuarioId = Number(req.body.usuarioId);
        const conteudoId = Number(req.body.conteudoId);
        const concluido = req.body.concluido;

        if (
            !Number.isInteger(usuarioId) ||
            usuarioId <= 0 ||
            !Number.isInteger(conteudoId) ||
            conteudoId <= 0 ||
            typeof concluido !== "boolean"
        ) {
            return res.status(400).json({
                erro: "Informe usuarioId, conteudoId e concluido corretamente."
            });
        }

        const conteudoExiste = await prisma.conteudo.findUnique({
            where: { id: conteudoId }
        });

        if (!conteudoExiste) {
            return res.status(404).json({
                erro: "Conteúdo não encontrado."
            });
        }

        const progresso = await prisma.progressoConteudo.upsert({
            where: {
                usuarioId_conteudoId: {
                    usuarioId,
                    conteudoId
                }
            },
            update: {
                concluido,
                dataConclusao: concluido ? new Date() : null
            },
            create: {
                usuarioId,
                conteudoId,
                concluido,
                dataConclusao: concluido ? new Date() : null
            }
        });

        return res.status(200).json({
            mensagem: "Progresso atualizado com sucesso.",
            progresso
        });
    } catch (erro) {
        console.error("Erro ao atualizar progresso:", erro);

        return res.status(500).json({
            erro: "Erro ao salvar o progresso."
        });
    }
};

module.exports = {
    listar,
    atualizar
};