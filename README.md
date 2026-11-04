# Cats vs Zombie Dogs

Un juego 2D de supervivencia con vista cenital: lidera una colonia de gatos, rescata compañeros y enfréntate a oleadas de perros zombis en una ciudad abandonada.

**Proyecto abierto a la comunidad, en desarrollo activo**, creado con Godot y GDScript. Puedes aprender con su código, proponer mejoras, crear tus propias versiones y participar en su desarrollo. Consulta el alcance de la licencia al final de esta página.

[English guide](docs/README.en.md) · [Guía para jugadores](docs/PLAYER_GUIDE.md) · [Descargas](https://github.com/Jcmr5720/cats-vs-zombie-dogs/releases)

## Así se juega

![Combate contra perros zombis en una calle del Barrio Gatuno](docs/screenshots/gameplay-wave.png)

El gato dispara automáticamente al enemigo cercano. Muévete para esquivar, recoger experiencia y rescatar gatos que se suman a tu equipo.

![Inicio de una partida con el gato protagonista y el HUD de vida y experiencia](docs/screenshots/gameplay.png)

Las capturas muestran el juego ejecutándose realmente a 1280 × 720; el arte y la interfaz todavía están en evolución.

## Qué incluye

- Modo Historia con seis capítulos, cinemáticas y cuatro dificultades.
- Partidas libres con zonas desbloqueables y niveles de plaga.
- Tres ambientes: Barrio Gatuno, Parque Abandonado y Callejón Industrial.
- Armas automáticas, mejoras de nivel, hordas, minijefes y jefes.
- Gatos compañeros con roles de policía, médico e ingeniero.
- Sardinas, mejoras permanentes y progreso guardado entre partidas.
- Refugio con tienda, objetos colocables y bonificaciones para tus partidas.
- Gráficos procedurales y audio con controles de volumen.

![Menú principal de Cats vs Zombie Dogs](docs/screenshots/menu.png)

## Descargar y ejecutar

Para desarrollar necesitas la edición estándar de **Godot 4.6.3 stable** (sin .NET), utilizada también por las pruebas y exportaciones automáticas. El proyecto usa el renderizador Compatibility. Para jugar con un ejecutable, descarga el ZIP de tu sistema en [Releases](https://github.com/Jcmr5720/cats-vs-zombie-dogs/releases), extráelo y abre el juego; no necesitas instalar Godot. Consulta las notas de cada versión para conocer sus plataformas comprobadas. Si todavía no hay una versión publicada, puedes usar el proyecto fuente o los artefactos de [Actions](https://github.com/Jcmr5720/cats-vs-zombie-dogs/actions) (GitHub puede pedir iniciar sesión).

```bash
git clone https://github.com/Jcmr5720/cats-vs-zombie-dogs.git
cd cats-vs-zombie-dogs
godot --editor --path .
```

También puedes importar `project.godot` desde el gestor de proyectos. Espera a que termine la importación y pulsa **F5** para abrir el menú principal. No necesitas instalar paquetes, complementos ni configurar claves de API.

Para equipos sin soporte adecuado de Forward+, prueba el renderizador de compatibilidad:

```bash
godot --path . --rendering-method gl_compatibility
```

Las capturas de este README se tomaron con ese renderizador. Incluye presets para exportar Windows y Linux x86_64. Los commits en `main` generan artefactos en Actions; las etiquetas `v*` publican una versión preliminar después de pasar las comprobaciones.

## Controles

| Acción | Teclas |
| --- | --- |
| Moverse | WASD, flechas, stick izquierdo o cruceta |
| Pausa e información de la partida | Esc o Start |
| Volver al menú | Esc en menús o al terminar |
| Reiniciar tras victoria o derrota | R |
| Mejoras permanentes tras la partida | M |
| Cambiar mapa durante depuración | F1 / F2 / F3 |
| Estadísticas de rendimiento | F8 |

Las teclas de movimiento se pueden cambiar en **Opciones → Controles**. Las flechas permanecen disponibles. Los menús usan los controles de navegación de Godot (teclado o mando); las funciones de depuración siguen requiriendo teclado. La ayuda **Cómo jugar** está en el menú principal. El selector de idioma ofrece inglés para menús principales y guía; la campaña y parte de la interfaz siguen en español.

El disparo es automático. Acércate a un punto de rescate y permanece en su zona para incorporar un compañero. Los objetos del refugio aportan bonificaciones únicamente cuando están colocados.

## Participa

Son bienvenidos los reportes de errores, mejoras de accesibilidad, traducciones, balance, arte, audio, documentación y código.

1. Consulta las [incidencias](https://github.com/Jcmr5720/cats-vs-zombie-dogs/issues) o abre una con tu propuesta.
2. Crea un fork y una rama para tu cambio.
3. Comprueba el juego y las pruebas relevantes.
4. Envía un pull request explicando qué cambiaste y cómo lo probaste.

Lee [CONTRIBUTING.md](CONTRIBUTING.md) antes de aportar. No necesitas experiencia previa con todo el proyecto para empezar.

## Desarrollo y pruebas

Importa primero los recursos y ejecuta las comprobaciones desde la raíz del proyecto:

```bash
godot --headless --editor --path . --import --quit
python3 tools/check_test_runner.py
python3 tools/test.py
```

Las pruebas cubren persistencia y recuperación, controles, cambio de mapa, partida, historia, refugio, flujo de interfaz y generación del mundo. El ejecutor usa datos de usuario temporales para no borrar tus partidas. Revisa también la salida: Godot puede registrar errores de script sin devolver un código de salida distinto de cero. Para cambios visuales, prueba además una partida con renderizado.

**Comprobaciones:** la advertencia anterior sobre `death_burst` se originó en el script auxiliar de captura, que no establecía la escena actual; no era una reproducción del arranque normal. Se corrigió el smoke para registrar esa escena y se añadió una protección al efecto. Las pruebas rechazan errores de script aunque Godot devuelva código cero. Algunas ejecuciones de pruebas aún pueden informar de objetos pendientes al cerrar; no se interpreta ese aviso como una prueba de estabilidad de una campaña completa.

Para exportar, instala las plantillas oficiales de **4.6.3 stable**, crea `build/linux` y `build/windows` y ejecuta:

```bash
godot --headless --path . --export-release Linux
godot --headless --path . --export-release Windows
```

Consulta [la guía de publicación](docs/RELEASING.md) para incluir licencias y preparar una descarga.

```text
scenes/   Escenas del juego y de los menús
scripts/  Lógica en GDScript
data/    Recursos de mapas, enemigos, armas y progresión
assets/   Recursos de audio
tests/   Pruebas ejecutables con Godot
docs/    Diseño, historial técnico y capturas
```

Consulta el [historial técnico de desarrollo](docs/DEVELOPMENT_HISTORY.md) y los documentos de [docs/](docs/) para conocer los sistemas y las etapas del proyecto. Ese historial conserva notas antiguas y puede diferir del estado actual.

## Licencia y recursos

El código, la documentación y los recursos originales de este proyecto se publican bajo la [licencia MIT](LICENSE): puedes usarlos, estudiarlos, modificarlos, redistribuirlos y utilizarlos comercialmente conservando el aviso de copyright y la licencia. Se proporcionan sin garantía.

Los sonidos de `assets/audio/ui/` son originales de **Jcmr5720** y también se ofrecen bajo MIT. Al reutilizar el código o los recursos, conserva el aviso de copyright de Jcmr5720 y el texto de la licencia. Consulta [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) para los créditos y los avisos del motor Godot.
