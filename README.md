# ParaNavidad

Carta interactiva para PC hecha con HTML, CSS y JavaScript. Haz clic en el sobre para abrirlo. El corazón se dispersa y aparece una rosa dibujada con caracteres. Recarga la página para volver a empezar.

![Sobre cerrado sobre un fondo de estrellas](media/sobre.png)

## Abrir la carta

Descarga el repositorio, extrae el ZIP y abre [index.html](index.html) en tu navegador. También puedes copiar solo ese archivo. Funciona sin conexión y no muestra botones, instrucciones ni atajos.

## Personalizarla

Todo el código de la carta está en [index.html](index.html). Cambia «Para ti» en la siguiente línea y conserva las comillas.

```html
<script id="msg" type="application/json">"Para ti"</script>
```

La función `rose()` define los pétalos. La función `draw(t, u)` dibuja el fondo, el sobre, el corazón, la rosa y la dedicatoria. Los tiempos se expresan en segundos desde la carga y desde el clic, respectivamente. La sección de interacción ajusta el lienzo a la ventana y comprueba si el clic cae dentro del sobre.

## Vídeo y capturas

[Vídeo MP4](media/ParaNavidad.mp4) · [Apertura](media/apertura.png) · [Rosa](media/rosa.png)

El vídeo horizontal dura 17 segundos a 30 fotogramas por segundo en 1920 × 1080, sin audio. El clic se simula en el segundo 4.

## Probar y exportar

Para ejecutar las herramientas de desarrollo necesitas Node.js con npm y FFmpeg con el codificador libx264 disponible en el PATH. Desde la carpeta del proyecto ejecuta

```sh
npm ci
npm test
npm run render
```

- [card.cjs](tools/card.cjs) carga el código de la carta con un reloj simulado y dibuja con @napi-rs/canvas.
- [test.cjs](tools/test.cjs) verifica la interacción y la ausencia de controles en tres resoluciones.
- [render.cjs](tools/render.cjs) regenera el MP4 y las tres capturas en `media/`, reemplazando los archivos anteriores.

Las fuentes dependen del sistema. Para la dedicatoria se usa Liberation Serif si está instalada, con una fuente serif como alternativa.
