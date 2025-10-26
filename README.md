# PHP TrueAsync Demo (sin Docker)

Demo de PHP asíncrono con NGINX Unit compilado con módulo PHP (TrueAsync).

## Requisitos
- Ubuntu/Debian, sudo, git
- PHP CLI + dev headers (los instala el script)

## 1) Instalar dependencias y compilar Unit
```bash
make deps
make build
```

## 2) Arrancar y cargar la app
```bash
make start
make logs   # ver logs en vivo
```

## 3) Probar endpoints
```bash
make smoke
# o manual:
curl http://127.0.0.1:8080/
curl http://127.0.0.1:8080/stream
curl http://127.0.0.1:8080/slow?ms=800
```

## 4) Benchmark (opcional, requiere 'wrk')
```bash
make bench
```

## 5) Recargar configuración tras cambios en unit/unit-config.json
```bash
make reload
```

## 6) Parar
```bash
make stop
```

---

### Estructura
- /opt/unit -> instalación de Unit
- /opt/app  -> copia de este repo para servir la app

### Notas
- El flag `"async": true` exige un build de Unit con SAPI TrueAsync.
- Cambia el listener a `"0.0.0.0:8080"` si necesitas exponerlo a la red.
