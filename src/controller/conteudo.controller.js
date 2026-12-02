
const prisma = require("../data/prisma");

const {
    materiaExiste,
    conteudoDuplicadoNaMateria
} = require("../services/conteudo.service");

// ADICIONAR CONTEÚDO
const adicionar = async (req, res) => {
    try {
        const {
            titulo,
            resumo,
            ordem,
            materiaId,
            duracao,
            conteudo
        } = req.body;

        if (
            !titulo ||
            !resumo ||
            ordem === undefined ||
            materiaId === undefined
        ) {
            return res.status(400).json({
                mensagem: "Título, resumo, ordem e matéria são obrigatórios."
            });
        }

        if (
            typeof titulo !== "string" ||
            typeof resumo !== "string" ||
            (duracao !== undefined && duracao !== null && typeof duracao !== "string") ||
            (conteudo !== undefined && conteudo !== null && typeof conteudo !== "string")
        ) {
            return res.status(400).json({
                mensagem: "Os campos de texto devem ser informados como texto."
            });
        }

        const ordemNumero = Number(ordem);
        const materiaIdNumero = Number(materiaId);

        if (!Number.isInteger(ordemNumero) || ordemNumero <= 0) {
            return res.status(400).json({
                mensagem: "A ordem deve ser um número inteiro positivo."
            });
        }

        if (!Number.isInteger(materiaIdNumero) || materiaIdNumero <= 0) {
            return res.status(400).json({
                mensagem: "O ID da matéria deve ser um número inteiro positivo."
            });
        }

        if (!titulo.trim() || !resumo.trim()) {
            return res.status(400).json({
                mensagem: "Título e resumo não podem ficar vazios."
            });
        }

        const existeMateria = await materiaExiste(materiaIdNumero);

        if (!existeMateria) {
            return res.status(404).json({
                mensagem: "Matéria não encontrada."
            });
        }

        const existeConteudo = await conteudoDuplicadoNaMateria(
            titulo.trim(),
            materiaIdNumero
        );

        if (existeConteudo) {
            return res.status(409).json({
                mensagem: "Já existe um conteúdo com esse título nesta matéria."
            });
        }

        const novoConteudo = await prisma.conteudo.create({
            data: {
                titulo: titulo.trim(),
                resumo: resumo.trim(),
                ordem: ordemNumero,
                materiaId: materiaIdNumero,
                duracao: duracao?.trim() || null,
                conteudo: conteudo?.trim() || null
            }
        });

        return res.status(201).json({
            mensagem: "Conteúdo cadastrado com sucesso.",
            conteudo: novoConteudo
        });

    } catch (erro) {
        console.error("Erro ao adicionar conteúdo:", erro);

        return res.status(500).json({
            mensagem: "Erro ao cadastrar conteúdo.",
            erro: erro.message
        });
    }
};

// LISTAR CONTEÚDOS
const listar = async (req, res) => {
    try {
        const { materiaId } = req.query;

        const filtro = {};

        if (materiaId !== undefined) {
            const materiaIdNumero = Number(materiaId);

            if (!Number.isInteger(materiaIdNumero) || materiaIdNumero <= 0) {
                return res.status(400).json({
                    mensagem: "O ID da matéria informado é inválido."
                });
            }

            filtro.materiaId = materiaIdNumero;
        }

        const conteudos = await prisma.conteudo.findMany({
            where: filtro,
            orderBy: {
                ordem: "asc"
            }
        });

        return res.status(200).json({
            mensagem: "Conteúdos listados com sucesso.",
            conteudos
        });

    } catch (erro) {
        console.error("Erro ao listar conteúdos:", erro);

        return res.status(500).json({
            mensagem: "Erro ao listar conteúdos.",
            erro: erro.message
        });
    }
};

// BUSCAR CONTEÚDO POR ID
const buscar = async (req, res) => {
    try {
        const id = Number(req.params.id);

        if (!Number.isInteger(id) || id <= 0) {
            return res.status(400).json({
                mensagem: "ID do conteúdo inválido."
            });
        }

        const conteudo = await prisma.conteudo.findUnique({
            where: {
                id
            }
        });

        if (!conteudo) {
            return res.status(404).json({
                mensagem: "Conteúdo não encontrado."
            });
        }

        return res.status(200).json({
            mensagem: "Conteúdo encontrado com sucesso.",
            conteudo
        });

    } catch (erro) {
        console.error("Erro ao buscar conteúdo:", erro);

        return res.status(500).json({
            mensagem: "Erro ao buscar conteúdo.",
            erro: erro.message
        });
    }
};

module.exports = {
    adicionar,
    listar,
    buscar
};
