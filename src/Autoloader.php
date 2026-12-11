<?php

declare(strict_types=1);

namespace App;

final class Autoloader
{
    private const PREFIX = 'App\\';

    public static function register(): void
    {
        spl_autoload_register([self::class, 'load']);
    }

    private static function load(string $className): void
    {
        if (!str_starts_with($className, self::PREFIX)) {
            return;
        }

        $relativePath = substr($className, strlen(self::PREFIX));
        $file = dirname(__DIR__) . '/Src/' . str_replace('\\', '/', $relativePath) . '.php';

        if (is_file($file)) {
            require_once $file;
        }
    }
}
