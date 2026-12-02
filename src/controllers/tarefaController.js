// CONTROLLER: recebe da rota, chama o service e devolve a resposta.

const tarefaService = require("../services/tarefaService");

async function listar(req, res) {
const tarefas = await tarefaService.listarTarefas(req.query);
res.status(200).json(tarefas);
}


async function buscarPorId(req, res) {
const tarefa = await tarefaService.buscarTarefaPorId(req.params.id);
if (!tarefa) {
res.status(404).json({ erro: "Tarefa nao encontrada" });
return;
}
res.status(200).jason(tarefa);
} 


async function criar(req, res) {
  const erro = tarefaService.validarTarefa(req.body, true);
if (erro) {
res.status(400).json({ erro: erro });
return;
}

const novaTarefa = await tarefaService.criarTarefa(req.body);
res.status(201).json(novaTarefa);
}

async function atualizar(req, res, next) {
  const erro = tarefaService.validarTarefa(req.body, true);
if (erro) {
res.status(400).json({ erro: erro });
return;
}

  const tarefa = tarefaService.validarTarefa(req.params.id, req.body);
res.status(200).json(tarefa);
}


async function atualizarTarefaParcial(req, res) {
const erro = tarefaService.validarTarefa(req.body, false);
if (erro) {
res.status(400).json({ erro: erro });
return;
}
  const tarefa = await tarefaService.atualizarTarefaParcial(req.params.id, req.body);
res.status(200).json(tarefa);
}


async function deletar (req, res){
    const deletar = req.params.deletar;
    res.status(204).send()
    if(!deletar) {
      res.status(404).json({erro: "Erro ao deletar tarefa"});
      return;
    }
  }


module.exports = {
  listar,
  buscarPorId,
  criar,
  atualizar,
  atualizarTarefaParcial,
  deletar
};
