<?php

declare(strict_types=1);

namespace App;

use App\Controller\BookController;
use App\Controller\ErrorController;
use App\Controller\HomeController;

final class Router
{
    private const ROUTES = [
        'GET' => [
            '' => [HomeController::class, 'index'],
            'livres' => [BookController::class, 'index'],
            'livre' => [BookController::class, 'show'],
        ],
        'POST' => [
        ],
    ];

    public function run(): void
    {
        $segments = $this->extractSegments();
        $route = array_shift($segments);
        $httpMethod = $_SERVER['REQUEST_METHOD'] ?? 'GET';
        $target = self::ROUTES[$httpMethod][$route] ?? null;

        if ($target === null) {
            (new ErrorController())->notFound();
            return;
        }

        [$controllerClass, $action] = $target;
        $controller = new $controllerClass();
        $controller->$action(...$segments);
    }

    private function extractSegments(): array
    {
        $path = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?? '/';
        $path = trim($path, '/');

        if ($path === '') {
            return [''];
        }

        return array_map('rawurldecode', explode('/', $path));
    }
}
