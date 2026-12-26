<?php
$page = $_GET['page']??'accueil';
switch($page){
    case 'accueil':
       require_once __DIR__ . '/../app/controllers/AccueilController.php';
        $ac = new AccueilController();
      $ac->index();
        break;
    case 'services':
        require_once __DIR__ . '/../app/controllers/ServiceController.php'; 
        $sc = new ServiceController();
        $sc->index(); 
        break;
    case 'clients':
        echo " Bienvenue mes clients votre satisfaction notre priorité";
        break;
    default:
       http_response_code(404);
       echo "page introuvable";        

}

