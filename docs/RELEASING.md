# Compilar y publicar

Motor y plantillas: **Godot 4.6.3 stable**, edición estándar. Renderizador: Compatibility. Los presets exportan Windows y Linux x86_64; `build/` no se versiona.

1. Importa el proyecto y ejecuta `python3 tools/check_test_runner.py` y `python3 tools/test.py`.
2. Instala las plantillas de exportación oficiales de esa versión, manteniendo la verificación TLS y comprobando las sumas oficiales si las descargas manualmente.
3. Crea `build/linux` y `build/windows` y exporta con `godot --headless --path . --export-release Linux` y `godot --headless --path . --export-release Windows`.
4. Incluye `LICENSE`, `THIRD_PARTY_NOTICES.md` y el `COPYRIGHT.txt` de Godot 4.6.3 (como `GODOT_COPYRIGHT.txt`) en cada ZIP. No distribuyas únicamente el ejecutable sin los avisos.
5. Prueba en cada sistema: menú, primera partida, movimiento, pausa, nivel, derrota/reinicio, refugio y persistencia al cerrar/abrir. En Windows esta comprobación debe hacerse realmente en Windows. No anuncies una plataforma como probada solo porque exportó.
6. Para publicar una versión preliminar, actualiza `config/version` en `project.godot` y crea/sube una etiqueta exacta (p. ej. `v0.1.0-preview.2`) sobre el commit comprobado que ya esté en `main`. El workflow valida, exporta, empaqueta y publica ZIP y `SHA256SUMS.txt` mediante una GitHub Release preliminar. El trabajo de publicación se ejecuta aislado del código que compila, no requiere claves personales y no reemplaza una versión existente. Verifica el resultado de Actions; subir una etiqueta no prueba que haya terminado correctamente.

Los commits a main y los pull requests ejecutan las mismas pruebas y producen ZIP y sumas SHA-256 descargables en Actions. Las Actions utilizadas están fijadas a commits y Dependabot propone revisiones. La publicación necesita que GitHub Actions esté habilitado y permisos para crear Releases. La validación local no demuestra que el workflow remoto ya se haya ejecutado.

## Verificar descargas

En Linux, ejecuta `sha256sum --check SHA256SUMS.txt` en la carpeta de los ZIP. En Windows, compara `Get-FileHash .\cats-vs-zombie-dogs-windows-x86_64.zip -Algorithm SHA256` con la línea correspondiente. No confundas una suma de integridad con una firma digital. Las distribuciones no están firmadas comercialmente.

## Estado de plataformas

- Linux x86_64: desarrollo, pruebas automatizadas y arranque del ejecutable exportado comprobados en Linux. No equivale a completar toda la campaña.
- Windows x86_64: preset y exportación disponibles; prueba manual del ejecutable en Windows pendiente.
- macOS, web y móviles: sin exportación validada en esta versión.

La localización inglesa cubre menús principales y guía de inicio; la traducción completa de campaña queda como tarea comunitaria explícita.
