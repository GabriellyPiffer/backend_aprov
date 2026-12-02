const express = require("express");
const router = express.Router();

const {
    listar,
    atualizar
} = require("../controller/progressoConteudo.controller");

router.get("/listar", listar);
router.put("/atualizar", atualizar);

module.exports = router;