<?php
class Transacao {
    private $conn;

    public function __construct($db) {
        $this->conn = $db;
    }

    public function create($descricao, $valor, $tipo, $categoria) {
        $sql = "INSERT INTO transacoes (descricao, valor, tipo, categoria) VALUES (:descricao, :valor, :tipo, :categoria)";
        $stmt = $this->conn->prepare($sql);
        return $stmt->execute([
            ':descricao' => $descricao,
            ':valor' => $valor,
            ':tipo' => $tipo,
            ':categoria' => $categoria
        ]);
    }

    public function all() {
        $sql = "SELECT * FROM transacoes ORDER BY data DESC";
        return $this->conn->query($sql)->fetchAll(PDO::FETCH_ASSOC);
    }
}