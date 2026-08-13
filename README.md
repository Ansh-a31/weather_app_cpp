<p align="center">
  <img src="https://img.shields.io/badge/Qt-6.8+-41CD52?style=for-the-badge&logo=qt&logoColor=white" alt="Qt 6.8+"/>
  <img src="https://img.shields.io/badge/C++-17-00599C?style=for-the-badge&logo=cplusplus&logoColor=white" alt="C++"/>
  <img src="https://img.shields.io/badge/QML-UI-00D8FF?style=for-the-badge" alt="QML"/>
  <img src="https://img.shields.io/badge/CMake-Build-064F8C?style=for-the-badge&logo=cmake&logoColor=white" alt="CMake"/>
</p>

<h1 align="center">Weather</h1>

<p align="center">
  <em>A sky-reactive desktop weather experience — built with Qt, QML &amp; C++</em>
</p>

<p align="center">
  Search a place. Feel the sky change.<br/>
  Live temperature, location, and atmosphere in one calm composition.
</p>

---

## Why this app

Most weather UIs dump numbers into cards.  
**Weather** keeps the first screen simple: one place, one temperature, one living sky.

| Clear mornings | Soft gold → blue wash |
| Overcast days | Cool slate gradients |
| Rain | Deep blues + drifting streaks |
| Night | Quiet indigo tones |

The interface responds as conditions change — not just the labels.

---

## Highlights

- **Location search** — type a city and fetch live conditions
- **Sky-state UI** — idle · clear · cloudy · rain · night
- **Motion with purpose** — gradient transitions, sun drift, rain accents
- **Native desktop** — Qt Quick on Windows, macOS, and Linux
- **Clean architecture** — QML for presentation, C++ for networking

---

## Stack at a glance

```text
┌─────────────┐     ┌──────────────────┐     ┌─────────────┐
│   Main.qml  │────▶│  BackendHelper   │────▶│ Live weather│
│  (Qt Quick) │◀────│   (C++ / Net)    │◀────│    data     │
└─────────────┘     └──────────────────┘     └─────────────┘
```

| Layer        | Choice                          |
|--------------|---------------------------------|
| Interface    | Qt Quick / QML                  |
| Networking   | `QNetworkAccessManager`         |
| Bridge       | C++ QML singleton               |
| Build system | CMake + Qt 6.8+                 |

---

## Prerequisites

Make sure you have:

- **Qt 6.8+** with **Quick** and **Network**
- **CMake** 3.16 or newer
- A modern C++ compiler (MSVC · MinGW · Clang · GCC)
- An active internet connection

> **Windows tip:** Install Qt via the official online installer, then open the project in **Qt Creator**.

---

## Quick start

### Clone

```bash
git clone https://github.com/Ansh-a31/weather_app_cpp.git
cd weather_app_cpp
```

### Qt Creator *(recommended)*

1. **File → Open File or Project** → select `CMakeLists.txt`
2. Choose a Qt **6.8+** kit
3. Build & run the `appWeather_App` target

### Command line

```bash
cmake -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x.x/gcc_64
cmake --build build
```

> On Windows, `CMAKE_PREFIX_PATH` often looks like  
> `C:/Qt/6.8.0/msvc2022_64`

### Launch

```bash
# Linux / macOS
./build/appWeather_App

# Windows
build\Debug\appWeather_App.exe
```

---

## Using the app

```text
  ┌──────────────────────────────────────────┐
  │  Weather                                 │
  │                                          │
  │           39°                            │
  │     Delhi, India                         │
  │                                          │
  │  [ Enter location .... ] [ Get Weather ] │
  └──────────────────────────────────────────┘
```

1. Launch **Weather**
2. Enter a location — e.g. `Delhi`, `London`, `Tokyo`
3. Click **Get Weather** (or press Enter)
4. Watch temperature, place, and sky theme update together

---

## Project map

```text
weather_app_cpp/
│
├── CMakeLists.txt       ▸ project & Qt module wiring
├── main.cpp             ▸ app entry · loads QML
├── Main.qml             ▸ sky UI · search · state
├── backendhelper.h/.cpp ▸ network + JSON bridge
├── importedcontent/     ▸ optional design imports
└── README.md            ▸ you are here
```

### Flow

1. QML calls `BackendHelper.makeApiRequest(location)`
2. C++ fetches live weather over HTTPS and parses the JSON payload
3. A `locationDataReceived` signal delivers name, country, and temperature
4. QML updates the readout and switches the sky mode

---

## Notes

- Targets **Qt 6.8+** (`qt_standard_project_setup`)
- Requires outbound HTTPS for live conditions
- Drop Figma→Qt exports into `importedcontent/` (auto-picked up if a `CMakeLists.txt` is present)

---

## Troubleshooting

| Symptom | Fix |
|---------|-----|
| Qt not found | Set `-DCMAKE_PREFIX_PATH` or open via Qt Creator |
| No weather shown | Check network · confirm the location string · watch debug output |
| `QJsonArray` incomplete type | Ensure `#include <QJsonArray>` is available |
| Overlapping controls | Use `Layout.*` inside layouts — avoid `anchors` on layout children |

---

<p align="center">
  <sub>Crafted with Qt · QML · C++</sub>
</p>
