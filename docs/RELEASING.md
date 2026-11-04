# Compilar y publicar

Motor y plantillas: **Godot 4.6.3 stable**, edición estándar. Renderizador: Compatibility. Los presets exportan Windows y Linux x86_64; `build/` no se versiona.

1. Importa el proyecto y ejecuta `python3 tools/check_test_runner.py` y `python3 tools/test.py`.
2. Instala las plantillas de exportación oficiales de esa versión, manteniendo la verificación TLS y comprobando las sumas oficiales si las descargas manualmente.
3. Crea `build/linux` y `build/windows` y exporta con `godot --headless --path . --export-release Linux` y `godot --headless --path . --export-release Windows`.
4. Incluye `LICENSE`, `THIRD_PARTY_NOTICES.md` y el `COPYRIGHT.txt` de Godot 4.6.3 (como `GODOT_COPYRIGHT.txt`) en cada ZIP. No distribuyas únicamente el ejecutable sin los avisos.
5. Prueba en cada sistema: menú, primera partida, movimiento, pausa, nivel, derrota/reinicio, refugio y persistencia al cerrar/abrir. En Windows esta comprobación debe hacerse realmente en Windows. No anuncies una plataforma como probada solo porque exportó.
6. Para publicar una versión preliminar, crea y sube una etiqueta `v*` sobre el commit comprobado. El workflow valida, exporta, empaqueta y publica los ZIP mediante una GitHub Release preliminar. Verifica el resultado de Actions; subir una etiqueta no prueba que haya terminado correctamente.

Los commits a main y los pull requests ejecutan las mismas pruebas y producen artefactos descargables en Actions. La publicación necesita que GitHub Actions esté habilitado y permisos para crear Releases. La validación local no demuestra que el workflow remoto ya se haya ejecutado.

## Estado de plataformas

- Linux x86_64: desarrollo, pruebas automatizadas y arranque del ejecutable exportado comprobados en Linux. No equivale a completar toda la campaña.
- Windows x86_64: preset y exportación disponibles; prueba manual del ejecutable en Windows pendiente.
- macOS, web y móviles: sin exportación validada en esta versión.

La localización inglesa cubre menús principales y guía de inicio; la traducción completa de campaña queda como tarea comunitaria explícita.
