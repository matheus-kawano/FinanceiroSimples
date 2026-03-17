<?php
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../controllers/TransacaoController.php';

$db = Database::connect();
$controller = new TransacaoController();

$method = $_SERVER['REQUEST_METHOD'];
$uri = $_SERVER['REQUEST_URI'];

if ($uri === '/transacoes' && $method === 'GET') {
    $controller->index($db);
}

if ($uri === '/transacoes' && $method === 'POST') {
    $controller->store($db);
}