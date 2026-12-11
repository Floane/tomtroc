<?php

declare(strict_types=1);

namespace App\Controller;

final class ErrorController
{
    public function notFound(): void
    {
        http_response_code(404);
        echo '<h1>Erreur 404</h1><p>Cette page n\'existe pas.</p>';
    }
}
