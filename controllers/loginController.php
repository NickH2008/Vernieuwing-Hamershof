<?php

class loginController
{
    public function __construct($router)
    {
        $router->get('/login', [$this, 'index']);
    }

    public function index(){
        include __DIR__ . '/../public/login.php';
    }

}