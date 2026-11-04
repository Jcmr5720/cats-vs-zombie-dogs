# Cats vs Zombie Dogs

Un juego 2D de supervivencia con vista cenital: lidera una colonia de gatos, rescata compañeros y enfréntate a oleadas de perros zombis en una ciudad abandonada.

**Proyecto abierto a la comunidad, en desarrollo activo**, creado con Godot y GDScript. Puedes aprender con su código, proponer mejoras, crear tus propias versiones y participar en su desarrollo. Consulta el alcance de la licencia al final de esta página.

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

Necesitas la edición estándar de **Godot 4** (sin .NET). La importación y las cinco pruebas del repositorio se han comprobado con **Godot 4.6.3 stable** en Linux. El proyecto declara 4.7 en `project.godot`; esa versión no se ha validado en este entorno.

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

Las capturas de este README se tomaron con ese renderizador. El repositorio contiene el proyecto fuente; no presupone que haya instaladores o binarios publicados.

## Controles

| Acción | Teclas |
| --- | --- |
| Moverse | WASD o flechas |
| Pausa e información de la partida | Esc |
| Volver al menú | Esc en menús o al terminar |
| Reiniciar tras victoria o derrota | R |
| Mejoras permanentes tras la partida | M |
| Cambiar mapa durante depuración | F1 / F2 / F3 |
| Estadísticas de rendimiento | F8 |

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
for test in tests/test_*.gd; do
  godot --headless --path . --script "$test" || exit 1
done
```

Las cinco pruebas cubren partida, historia, refugio, flujo de interfaz y generación del mundo. Revisa también la salida: Godot puede registrar errores de script sin devolver un código de salida distinto de cero. Para cambios visuales, prueba además una partida con renderizado.

**Incidencia conocida:** durante una partida gráfica se observó un error de referencia a un objeto liberado en `scripts/systems/feedback_manager.gd`, dentro de `death_burst`. Las pruebas existentes pasan, pero no cubren ese caso visual. El smoke de partida también informa de objetos pendientes al salir.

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
