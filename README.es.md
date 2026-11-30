# dtn7-rs-alpine

[Read in English](README.md)

Imagen de contenedor ligera basada en Alpine para [dtn7-rs](https://github.com/dtn7/dtn7-rs),
una implementación en Rust del Bundle Protocol versión 7 ([RFC 9171](https://www.rfc-editor.org/rfc/rfc9171)).

La imagen incluye el daemon `dtnd` y las herramientas de línea de comandos `dtnsend`, `dtnrecv`,
`dtnping`, `dtnquery` y `dtntrigger`.

## Imagen

Las imágenes se publican en el GitHub Container Registry:

```
ghcr.io/vitokosk8/dtn7-rs-alpine:latest
```

Descarga la imagen para tu arquitectura (`linux/amd64` o `linux/arm64`):

```sh
docker pull ghcr.io/vitokosk8/dtn7-rs-alpine:latest
```

## Construcción local

```sh
docker build -t dtn7-rs-alpine .
```

La versión de dtn7-rs se fija con el argumento de construcción `DTN7_VERSION` (por defecto `0.21.0`):

```sh
docker build --build-arg DTN7_VERSION=0.21.0 -t dtn7-rs-alpine .
```

## Comprobación rápida

```sh
docker run --rm ghcr.io/vitokosk8/dtn7-rs-alpine:latest --help
```

## Ejecutar un nodo

El punto de entrada es `dtnd`, así que las opciones se pasan directamente. Por ejemplo, un nodo
con enrutamiento epidémico y la capa de convergencia MTCP:

```sh
docker run --rm ghcr.io/vitokosk8/dtn7-rs-alpine:latest \
  -n node1 -r epidemic -C mtcp -e incoming
```

Ejecuta `dtnd --help` para ver todas las opciones.

## Integración continua

El flujo de `.github/workflows/docker.yml` construye una imagen multiarquitectura
(`linux/amd64`, `linux/arm64`) y la publica en GHCR en cada push a `main` y en cada
etiqueta `v*`. Los pull requests construyen la imagen sin publicarla.

## Licencia

Doble licencia MIT o Apache-2.0, igual que dtn7-rs. Consulta el proyecto original para más detalles.
