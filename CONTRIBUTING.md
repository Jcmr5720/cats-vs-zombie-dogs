# Cómo contribuir

¡Gracias por participar en Cats vs Zombie Dogs! Puedes contribuir con código, pruebas, documentación, traducciones, accesibilidad, balance y recursos originales o compatibles con la licencia del proyecto.

## Reportar un error o proponer una mejora

Abre una incidencia con una descripción concreta. Para errores incluye la versión de Godot, sistema operativo, pasos para reproducir, resultado esperado y resultado observado. Si puedes, adjunta una captura o el registro sin datos personales. Para cambios grandes, explica primero tu propuesta en una incidencia.

## Preparar un pull request

1. Haz un fork, clónalo y crea una rama con un nombre descriptivo.
2. Importa `project.godot` en Godot. Consulta los comandos y la versión comprobada en el README.
3. Mantén cada cambio enfocado y respeta el estilo GDScript existente.
4. Ejecuta `python3 tools/test.py` (el ejecutor detecta aserciones y errores de script aunque Godot devuelva cero); para cambios visuales, abre el juego y adjunta capturas del antes y después.
5. Explica el problema, la solución y las comprobaciones realizadas en tu pull request. Vincula la incidencia si existe.

No incluyas `.godot/`, datos de guardado personales, credenciales ni archivos generados innecesarios. Conserva los archivos `.uid` que Godot utiliza para referenciar recursos.

## Licencia de los aportes

Al enviar un aporte aceptas publicarlo bajo MIT, tal como se describe en el README. Aporta únicamente contenido que puedas autorizar. Si incluyes recursos de terceros, indica autor, enlace de origen, licencia exacta y atribuciones necesarias en `THIRD_PARTY_NOTICES.md`; no incorpores recursos de procedencia desconocida.

Trata a las demás personas con respeto y sigue el [código de conducta](CODE_OF_CONDUCT.md). Lee la [hoja de ruta](docs/ROADMAP.md) para encontrar áreas de colaboración. Para vulnerabilidades sigue [SECURITY.md](SECURITY.md), no una incidencia pública.
