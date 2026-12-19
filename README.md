<div align="center">
  <img width="96" height="96" alt="Taskzilla icon" src="docs/images/icon-256.png" />

  <h1>Taskzilla</h1>

  <img src="https://img.shields.io/badge/Platform-Omarchy-5dff2e?style=flat-square&logo=archlinux&logoColor=white" alt="Platform: Omarchy" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="License: MIT" /></a>
  <br />
  <a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=flat-square&logo=paypal&logoColor=white" alt="Donate with PayPal" /></a>
  <a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Support-Patreon-F96854?style=flat-square&logo=patreon&logoColor=white" alt="Support on Patreon" /></a>

  <p><a href="#english">English</a> | <a href="#espanol">Español</a></p>
</div>

<a id="english"></a>

**An Omarchy bar widget that shows which programs use your memory and CPU, and closes the one that misbehaves.**

Latest release: `1.0.0`.

<div align="center">
  <img src="docs/images/panel-english.png" alt="The Taskzilla panel: memory and processor totals, and a list of programs with a usage bar each" width="460" />
</div>

---

## Features

- **The whole PC at a glance**
  - Memory in use out of the total, and processor use.
- **Programs, not PIDs**
  - One row per program with its name, icon and a bar that compares it with the heaviest one.
  - Sort by `Memory` or `CPU`. CPU is a share of the whole processor, not of one core.
  - Click a program to see its processes. Background services are folded under `System`.
- **Closing**
  - `Close` appears on the selected row and always asks first; `Cancel` is the default.
  - If a program does not respond after a few seconds, the button becomes `Force`.
- **Languages**
  - English and Spanish. It follows the system's language, or the one set in the widget's `Language` option.

## Screenshots

| Programs | Confirmation |
|---|---|
| ![Taskzilla panel in English](docs/images/panel-english.png) | ![Confirmation before closing a program](docs/images/confirm-english.png) |

## Quick start

1. Install it:

   ```bash
   omarchy plugin add https://github.com/borferkic/taskzilla.git --enable --yes
   ```

2. Click the chip icon in the bar.
3. Optional: choose the language, whatever the system uses (`Auto`, `English` or `Español`):

   ```bash
   omarchy bar set io.github.borferkic.taskzilla language English
   ```

4. Optional: a shortcut in `~/.config/hypr/bindings.lua`:

   ```lua
   o.bind("SUPER + CTRL + P", "Taskzilla", "omarchy-shell shell toggle io.github.borferkic.taskzilla")
   ```

| Key | Action |
|---|---|
| Arrows | Move, open and fold |
| `Enter` | Show a program's processes |
| `x` | Close the selected row (asks first) |
| `s` | Switch between memory and CPU |
| `/` | Search |
| `Esc` | Leave the search, then close the panel |

To remove it:

```bash
omarchy plugin remove io.github.borferkic.taskzilla
```

> [!NOTE]
> Memory is the sum of each process's resident memory. Shared pages count once per process, so programs can add up to more than the total in use.

## Requirements

- Omarchy 4.5 or later, with its Quickshell shell.
- Python 3, which Omarchy already installs. No other packages.

## How it works

```text
┌──────────────┐   every 2 s, only while open   ┌──────────────────┐
│  Bar panel   │ ─────────────────────────────▶ │  bin/omaprocess  │
│    (QML)     │ ◀───────────── JSON ────────── │     (Python)     │
└──────────────┘                                └────────┬─────────┘
                                                         ▼
                                   /proc · cgroups · .desktop files · Hyprland
```

The helper groups your processes by the systemd unit they run in and names each group from its window, its `.desktop` entry or its unit. Programs are stopped through your own systemd user manager, or with `SIGTERM` when they have no unit; `Force` sends `SIGKILL`.

## Privacy and safety

- **Only your processes.** Nothing owned by root or other users is listed or closed.
- **The session is protected.** The shell, your systemd user manager and the login session are never closed.
- **No telemetry.** It makes no network connections.
- **Local data only.** It keeps the last CPU sample in `$XDG_RUNTIME_DIR/taskzilla/`, which is cleared at logout.

## Build and run

There is nothing to build. To run the tests:

```bash
make test
```

They need `python3` and `node`, and never touch real processes.

## Project structure

```text
Panel.qml        # bar icon and panel
Helper.qml       # runs the Python helper
Model.js         # rows, sorting and texts, without QML
components/      # the rows, the bar and the close button
bin/ lib/        # the helper: reads, groups, names and closes
i18n/            # English and Spanish texts
tests/           # Python and JavaScript tests
```

## License and contributing

MIT, see [`LICENSE`](LICENSE). Taskzilla is based on [OmaProcess](https://github.com/vladimirstempel/omaprocess) by stempelv (MIT), with a new panel, machine totals, Spanish and fixes to how programs are named. Issues and pull requests are welcome.

## Support the project

If Taskzilla is useful to you, you can support it on [PayPal](https://paypal.me/borissdk) or [Patreon](https://patreon.com/borissdk). Thank you!

<a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white" alt="Donate with PayPal" /></a>
<a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Support-Patreon-F96854?style=for-the-badge&logo=patreon&logoColor=white" alt="Support on Patreon" /></a>

---

<a id="espanol"></a>

## Español

**Un widget para la barra de Omarchy que muestra qué programas usan la memoria y la CPU, y cierra el que da problemas.**

Última versión: `1.0.0`.

<div align="center">
  <img src="docs/images/panel-spanish.png" alt="El panel de Taskzilla: totales de memoria y procesador, y la lista de programas con su barra de uso" width="460" />
</div>

### Funcionalidades

- **Todo el PC de un vistazo**
  - Memoria en uso sobre el total y uso del procesador.
- **Programas, no PID**
  - Una fila por programa con su nombre, su icono y una barra que lo compara con el más pesado.
  - Se ordena por `Memoria` o `CPU`. La CPU es sobre todo el procesador, no sobre un núcleo.
  - Un clic en un programa muestra sus procesos. Los servicios de fondo están plegados en `Sistema`.
- **Cierre**
  - `Cerrar` aparece en la fila seleccionada y siempre pregunta antes; la opción por defecto es `Cancelar`.
  - Si un programa no responde tras unos segundos, el botón pasa a ser `Forzar`.
- **Idiomas**
  - Inglés y español. Sigue el idioma del sistema o el elegido en la opción `Language` del widget.

### Capturas

| Programas | Confirmación |
|---|---|
| ![Panel de Taskzilla en español](docs/images/panel-spanish.png) | ![Confirmación antes de cerrar un programa](docs/images/confirm-spanish.png) |

### Inicio rápido

1. Instálalo:

   ```bash
   omarchy plugin add https://github.com/borferkic/taskzilla.git --enable --yes
   ```

2. Haz clic en el icono de chip de la barra.
3. Opcional: elige el idioma, sea cual sea el del sistema (`Auto`, `English` o `Español`):

   ```bash
   omarchy bar set io.github.borferkic.taskzilla language Español
   ```

4. Opcional: un atajo en `~/.config/hypr/bindings.lua`:

   ```lua
   o.bind("SUPER + CTRL + P", "Taskzilla", "omarchy-shell shell toggle io.github.borferkic.taskzilla")
   ```

| Tecla | Acción |
|---|---|
| Flechas | Moverse, abrir y plegar |
| `Enter` | Mostrar los procesos de un programa |
| `x` | Cerrar la fila seleccionada (pregunta antes) |
| `s` | Cambiar entre memoria y CPU |
| `/` | Buscar |
| `Esc` | Salir de la búsqueda y luego cerrar el panel |

Para quitarlo:

```bash
omarchy plugin remove io.github.borferkic.taskzilla
```

> [!NOTE]
> La memoria es la suma de la memoria residente de cada proceso. Las páginas compartidas cuentan una vez por proceso, así que los programas pueden sumar más que el total en uso.

### Requisitos

- Omarchy 4.5 o posterior, con su shell de Quickshell.
- Python 3, que Omarchy ya instala. Ningún otro paquete.

### Privacidad y seguridad

- **Solo tus procesos.** No muestra ni cierra nada de root ni de otros usuarios.
- **La sesión está protegida.** Nunca cierra el shell, tu gestor de systemd ni la sesión.
- **Sin telemetría.** No hace conexiones de red.
- **Solo datos locales.** Guarda la última muestra de CPU en `$XDG_RUNTIME_DIR/taskzilla/`, que se borra al cerrar sesión.

### Compilar y ejecutar

No hay nada que compilar. Para correr las pruebas, con `python3` y `node`:

```bash
make test
```

### Licencia y contribuciones

MIT, ver [`LICENSE`](LICENSE). Taskzilla se basa en [OmaProcess](https://github.com/vladimirstempel/omaprocess) de stempelv (MIT), con un panel nuevo, los totales del PC, español y correcciones en los nombres de los programas. Los issues y pull requests son bienvenidos.

### Apoya el proyecto

Si Taskzilla te sirve, puedes apoyarlo en [PayPal](https://paypal.me/borissdk) o [Patreon](https://patreon.com/borissdk). ¡Gracias!

<a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donar-PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white" alt="Donar con PayPal" /></a>
<a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Apoyar-Patreon-F96854?style=for-the-badge&logo=patreon&logoColor=white" alt="Apoyar en Patreon" /></a>
