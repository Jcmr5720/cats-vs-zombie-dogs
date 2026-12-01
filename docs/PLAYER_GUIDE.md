# Guía para jugar

## Primera partida

Abre el ejecutable de tu sistema o pulsa F5 en Godot 4.6.3. En el menú puedes consultar **Como jugar**, empezar Historia o entrar en Partida libre. Elige dificultad Fácil si es tu primera vez. Las zonas libres se desbloquean al avanzar en Historia.

Muévete con WASD, flechas, stick izquierdo o cruceta. El disparo es automático: mantén distancia de los perros y recoge los objetos de experiencia. Al subir de nivel, elige una mejora. Para rescatar un gato, acércate a su punto y permanece dentro del área hasta completar el rescate. Consulta el objetivo arriba a la derecha. Esc o Start pausa y muestra los detalles de la partida.

En Opciones puedes cambiar las teclas de movimiento, restaurar sus valores, ajustar audio, efectos, sacudidas y pantalla completa. Las flechas siempre funcionan. El inglés del selector cubre menús principales y ayuda; la campaña conserva su texto español. El mando no sustituye los atajos de depuración del teclado.

Las Sardinas compran mejoras permanentes y objetos del refugio. Comprar no activa el bonus: **coloca el objeto en un slot**. Abandonar una partida conserva el progreso de misiones guardado; no equivale a ganar ni entrega las recompensas de fin de partida.

## Descargar

Busca la última versión preliminar en Releases. Extrae **todo** el ZIP. En Windows abre `CatsVsZombieDogs.exe`; en Linux ejecuta `chmod +x CatsVsZombieDogs.x86_64` y después `./CatsVsZombieDogs.x86_64`. Las compilaciones de CI también se conservan como artefactos en Actions y pueden requerir iniciar sesión en GitHub.

Antes de extraer, compara el SHA-256 del ZIP con `SHA256SUMS.txt` de la versión. Los ejecutables no tienen firma comercial. Conserva los archivos de licencia incluidos. No hay una compilación de macOS ni de teléfonos validada. Windows se puede exportar desde Linux, pero requiere una prueba manual en Windows antes de anunciar compatibilidad verificada.

## Guardados y respaldos

El progreso vive en `cats_vs_zombie_dogs_save.json`, dentro de:

- Windows: `%APPDATA%/Godot/app_userdata/CatsVsZombieDogs/`
- Linux: `~/.local/share/godot/app_userdata/CatsVsZombieDogs/`
- macOS, al ejecutar desde el editor: `~/Library/Application Support/Godot/app_userdata/CatsVsZombieDogs/`

Si defines `XDG_DATA_HOME`, Linux usa esa ubicación en vez de `~/.local/share`. Cierra el juego antes de copiar la carpeta como respaldo. Los ajustes están en `cats_vs_zombie_dogs_settings.json`. El archivo `cats_vs_zombie_dogs_save_previous.json` conserva el guardado válido anterior; un archivo dañado o demasiado grande se conserva en `cats_vs_zombie_dogs_save_corrupt_backup.json` y el juego intenta recuperar la copia válida. No hay sincronización en la nube. Los ajustes inválidos vuelven a valores seguros sin afectar tu progreso.

Las misiones se guardan al completarse, al salir o cambiar de pantalla y periódicamente durante la sesión. Un cierre abrupto puede perder los últimos segundos aún no guardados. El guardado temporal y la sustitución reducen el riesgo de corrupción; no reemplazan tus respaldos.

## Reportar problemas

Incluye versión del juego/Godot, sistema, pasos y una captura. Si el problema afecta a una partida, conserva un respaldo y adjunta el registro revisándolo antes para evitar datos personales. No borres tu progreso como primera medida.
