const express = require('express');
const router = express.Router();
const redacaoController = require('../controller/redacao.controller');

// O método DEVE ser router.post e a subrota '/corrigir'
router.post('/corrigir', redacaoController.corrigir);

module.exports = router;