<?php

class bezoekonsController
{
    public function __construct($router)
    {
        $router->get('/bezoekons', [$this, 'index']);
    }

    public function index(){
        include __DIR__ . '/../public/bezoek_ons.php';
    }

}