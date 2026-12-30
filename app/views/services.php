<?php /** @var array $services */ ?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title> nos Services</title>
</head>
<body>
   <h1>Voici nos Services </h1>
   <ul>
    <?php foreach($services as $service): ?>
        <li> 
         <?= htmlspecialchars($service['nom'])  ?> -
         <?= htmlspecialchars($service['prix']) ?> FCFA
    
         </li>

    <?php endforeach; ?>

   </ul> 
</body>
</html>


    
    
   
   
   