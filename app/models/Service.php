<?php
class Service {
    private $pdo;

    public function __construct($pdo)
    { 
        $this->pdo = $pdo;
    }

    public function getAll(){
        $requete =  $this->pdo->query("SELECT * FROM services");
        return $requete->fetchAll(PDO::FETCH_ASSOC);
    }

}
