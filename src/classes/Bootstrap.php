<?php

require_once __DIR__ . '/../vendor/autoload.php';
require_once __DIR__ . '/Database.php';
require_once __DIR__ . '/Patient.php';

class Bootstrap {
    private $config;
    private $database;
    private $smarty;
    
    public function __construct() {
        $this->config = require __DIR__ . '/../config/config.php';
        $this->initDatabase();
        $this->initSmarty();
    }
    
    private function initDatabase() {
        $this->database = new Database($this->config['database']);
    }
    
    private function initSmarty() {
        $this->smarty = new Smarty\Smarty();
        $this->smarty->setTemplateDir($this->config['smarty']['template_dir']);
        $this->smarty->setCompileDir($this->config['smarty']['compile_dir']);
        
        // Create cache and compile directories if they don't exist
        if (!is_dir($this->config['smarty']['compile_dir'])) {
            mkdir($this->config['smarty']['compile_dir'], 0777, true);
        }
        
        // Set global template variables
        $this->smarty->assign('app_name', $this->config['app']['name']);
        $this->smarty->assign('base_url', $this->getBaseUrl());
    }
    
    private function getBaseUrl() {
        $protocol = isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on' ? 'https' : 'http';
        $host = $_SERVER['HTTP_HOST'] ?? 'localhost';
        return $protocol . '://' . $host;
    }
    
    public function getDatabase() {
        return $this->database;
    }
    
    public function getSmarty() {
        return $this->smarty;
    }
    
    public function getConfig() {
        return $this->config;
    }
}