<?php
require_once __DIR__ . '/../models/Transacao.php';

class TransacaoController {

    public function index($db) {
        $model = new Transacao($db);
        echo json_encode($model->all());
    }

    public function store($db) {
        $data = json_decode(file_get_contents("php://input"));
        $model = new Transacao($db);
        $model->create($data->descricao, $data->valor, $data->tipo, $data->categoria);
        echo json_encode(["message" => "Transação criada"]);
    }
}