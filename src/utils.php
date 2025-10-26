<?php
declare(strict_types=1);

/**
 * Helper de “sleep” cooperativo para DEMO.
 * En un runtime con TrueAsync real, este punto debería ceder el control al event loop.
 * Aquí usamos usleep como marcador de posición.
 */
function async_sleep_ms(int $ms): void
{
    usleep($ms * 1000);
}
