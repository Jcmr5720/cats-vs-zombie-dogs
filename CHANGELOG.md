# Cambios

## 0.1.0-preview.1

Primera preparación de distribución comunitaria; versión preliminar.

- Godot 4.6.3 estándar y Compatibility como renderizador predeterminado.
- Pruebas de UI esperadas hasta su finalización, runner aislado con detección de errores de script y control negativo.
- Guardado temporal, sustitución del archivo completo, copia válida anterior y recuperación de archivos dañados.
- Misiones con autosave, guardado inmediato al completarse y persistencia al navegar/salir.
- Corrección de F1/F2/F3 y protección del mapa de Historia frente a esos atajos.
- Protección de efectos sin escena actual y smoke de partida con escena registrada.
- Ayuda dentro del menú, controles de movimiento configurables y persistentes, stick/cruceta y pausa con Start.
- Foco en cartas de mejora y pausa para navegación con teclado/mando.
- Inglés para menús principales y guía; campaña y parte de la interfaz aún en español.
- Guía de jugadores, rutas de guardado, respaldos y documentación inglesa.
- Presets de Linux/Windows x86_64, workflow de pruebas/exportación y publicación preliminar al subir etiquetas v*.

Comprobaciones locales: pruebas de regresión, control negativo del runner, importación, exportaciones Linux/Windows y arranque del binario Linux. Windows requiere prueba manual en ese sistema; macOS, web y móviles no están validados. Los cierres forzados por herramientas headless pueden informar de objetos de audio pendientes.
