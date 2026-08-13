# Weather App (Qt / C++)

A lightweight desktop weather application built with **Qt 6**, **QML**, and **C++**. Enter a city or location, fetch live conditions from [wttr.in](https://wttr.in), and view temperature, place, and condition in a sky-themed UI that reacts to the weather.

---

## Features

- Search weather by location name
- Live data from the free [wttr.in](https://wttr.in) JSON API (`format=j1`)
- Sky-state UI that adapts to conditions (idle, clear, cloudy, rain, night)
- Animated background accents (sun disc, rain streaks, gradient transitions)
- Cross-platform Qt Quick desktop app (Windows, macOS, Linux)

---

## Tech stack

| Layer | Technology |
|-------|------------|
| UI | Qt Quick / QML (`Qt6::Quick`) |
| Networking | `QNetworkAccessManager` (`Qt6::Network`) |
| Backend | C++ `BackendHelper` QML singleton |
| Build | CMake + Qt 6.8+ |
| Weather API | [wttr.in](https://wttr.in) |

---

## Prerequisites

- **Qt 6.8+** with modules:
  - Qt Quick
  - Qt Network
- **CMake** 3.16+
- A C++17-compatible compiler (MSVC, MinGW, Clang, or GCC)
- Internet access (required to call wttr.in)

> Tip: On Windows, Qt Creator with the official Qt online installer is the simplest setup.

---

## Getting started

### Clone

```bash
git clone https://github.com/Ansh-a31/weather_app_cpp.git
cd weather_app_cpp
```

### Build with Qt Creator (recommended)

1. Open the project via `CMakeLists.txt` in Qt Creator.
2. Configure a Qt 6.8+ kit.
3. Build and run the `appWeather_App` target.

### Build from the command line

```bash
cmake -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x.x/gcc_64
cmake --build build
```

Replace `/path/to/Qt/...` with your local Qt install path (on Windows this is often something like `C:/Qt/6.8.0/msvc2022_64`).

### Run

```bash
./build/appWeather_App
# Windows example:
# build\Debug\appWeather_App.exe
```

---

## Usage

1. Launch the app.
2. Type a location (for example `Delhi`, `London`, or `New York`) in the search field.
3. Press **Get Weather** (or Enter).
4. The UI updates with region/city, country, temperature (°C), and a matching sky theme.

---

## Project structure

```text
weather_app_cpp/
├── CMakeLists.txt          # Qt/CMake project definition
├── main.cpp                # Application entry; loads QML module
├── Main.qml                # Sky-state UI and user interaction
├── backendhelper.h         # Network helper (QML singleton)
├── backendhelper.cpp       # wttr.in request + JSON parsing
├── importedcontent/        # Optional Figma → Qt design imports
└── README.md
```

### How it works

1. **QML** calls `BackendHelper.makeApiRequest(location)`.
2. **C++** requests `https://wttr.in/<location>?format=j1`.
3. The response is parsed for:
   - `nearest_area[0].region[0].value` → display name
   - `nearest_area[0].country[0].value` → country
   - `current_condition[0].temp_C` → temperature
4. `locationDataReceived` emits a map to QML, which updates labels and sky mode.

---

## Configuration notes

- **Qt version:** `CMakeLists.txt` expects Qt **6.8+** via `qt_standard_project_setup(REQUIRES 6.8)`.
- **Network:** The app needs outbound HTTPS access to `wttr.in`.
- **User-Agent:** Some environments block bare clients; if requests fail with an empty body, set a User-Agent header on `QNetworkRequest` in `makeApiRequest()`.
- **`importedcontent/`:** Optional folder for designs exported from Figma to Qt; picked up automatically if it contains a `CMakeLists.txt`.

---

## Troubleshooting

| Issue | What to try |
|-------|-------------|
| Build cannot find Qt | Pass `-DCMAKE_PREFIX_PATH` to your Qt kit, or open via Qt Creator |
| Empty / no weather data | Check internet; verify the location string; inspect `qDebug` JSON output |
| JSON / `QJsonArray` compile error | Ensure `#include <QJsonArray>` is present (already in `backendhelper.h`) |
| UI overlap | Prefer `Layout` properties inside `RowLayout`/`ColumnLayout`; avoid nesting `anchors.centerIn` on layout children |

---

## License

No license file is included yet. Add one if you plan to distribute or open-source the project formally.

---

## Acknowledgments

- Weather data courtesy of [wttr.in](https://wttr.in)
- Built with [Qt](https://www.qt.io/)
