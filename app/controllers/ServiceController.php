<?php
class ServiceController{
    
 function index(){
     $services = ['Services bureautiques et informatiques','Services administratifs',
     'Services destinés aux étudiants',
     'Services de communication et de design',
     'Services commerciaux',
     'Services de livraison et courses'];
  require_once __DIR__ . '/../views/services.php';  
}
}