<?php
declare(strict_types=1);

use NginxUnit\HttpServer;
use NginxUnit\Request;
use NginxUnit\Response;

require_once __DIR__ . '/utils.php';

/**
 * Endpoints de demo:
 *   GET /            → JSON hello
 *   GET /stream      → Respuesta chunked no bloqueante
 *   GET /slow?ms=500 → Simula I/O lenta sin bloquear otras peticiones
 */

set_time_limit(0);

HttpServer::onRequest(static function (Request $req, Response $res): void {
    $path = parse_url($req->getUri(), PHP_URL_PATH) ?: '/';

    // Cabeceras comunes (deben ir antes del primer write)
    $res->setHeader('Server', 'Unit/TrueAsync-Demo');
    $res->setHeader('X-Powered-By', 'PHP-TrueAsync');
    $res->setStatus(200);

    try {
        if ($path === '/') {
            $res->setHeader('Content-Type', 'application/json');
            $res->write(json_encode([
                'message'   => 'Hello from NGINX Unit TrueAsync!',
                'method'    => $req->getMethod(),
                'uri'       => $req->getUri(),
                'timestamp' => date('Y-m-d H:i:s'),
            ], JSON_UNESCAPED_SLASHES));
            $res->end();
            return;
        }

        if ($path === '/stream') {
            $res->setHeader('Content-Type', 'text/plain; charset=utf-8');
            $res->write("stream-start\n"); // envía headers

            for ($i = 1; $i <= 5; $i++) {
                async_sleep_ms(300);        // cooperativo (demo)
                $res->write("chunk-$i\n");
            }
            $res->write("stream-end\n");
            $res->end();
            return;
        }

        if ($path === '/slow') {
            $q = [];
            parse_str((string)parse_url($req->getUri(), PHP_URL_QUERY), $q);
            $ms = isset($q['ms']) ? max(0, (int)$q['ms']) : 500;

            $res->setHeader('Content-Type', 'application/json');
            async_sleep_ms($ms); // simula I/O

            $res->write(json_encode([
                'ok'        => true,
                'simulated' => "{$ms}ms",
                'note'      => 'Simulated slow I/O without blocking others.',
            ], JSON_UNESCAPED_SLASHES));
            $res->end();
            return;
        }

        // 404
        $res->setStatus(404);
        $res->setHeader('Content-Type', 'application/json');
        $res->write(json_encode(['error' => 'Not found', 'path' => $path]));
        $res->end();
    } catch (Throwable $e) {
        // 500
        $res->setStatus(500);
        $res->setHeader('Content-Type', 'application/json');
        $res->write(json_encode(['error' => 'internal', 'msg' => $e->getMessage()]));
        $res->end();
    }
});
