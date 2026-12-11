<?php

declare(strict_types=1);

namespace App\Controller;

final class BookController
{
    public function index(): void
    {
        echo '<h1>Nos livres à l\'échange</h1>';
    }

    public function show(?string $id = null): void
    {
        if ($id === null || !ctype_digit($id)) {
            (new ErrorController())->notFound();
            return;
        }

        echo '<h1>Détail du livre n°' . (int) $id . '</h1>';
    }
}
