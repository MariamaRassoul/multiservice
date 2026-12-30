<?php
class ServiceController{
    
 function index(){
     require_once __DIR__ .'/../../config/database.php';//connexion
     require_once  __DIR__ .'/../models/Service.php';//models

   $model = new Service($pdo);
      $services= $model->getAll();

  require_once __DIR__ . '/../views/services.php';  
}
}
