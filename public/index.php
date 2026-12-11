<?php

declare(strict_types=1);

require_once dirname(__DIR__) . '/src/Autoloader.php';

\App\Autoloader::register();

(new \App\Router())->run();
