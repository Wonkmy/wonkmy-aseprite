# Wonkmy Aseprite Workspace

This repository is a lightweight Windows workspace for building and modifying Aseprite.

The Aseprite source tree is tracked as a Git submodule at `_src\aseprite`, pointing to `Wonkmy/aseprite`. Build outputs and downloaded binary dependencies are intentionally not committed.

## Requirements

- Windows 11
- Visual Studio 2022 with "Desktop development with C++"
- Windows 10/11 SDK, tested with 10.0.26100.0
- CMake in `PATH`
- Git for Windows

## Setup

From this repository root:

```bat
setup.bat
```

This creates:

- `_src\aseprite` - Aseprite source submodule with its own nested submodules
- `_deps\skia` - Aseprite Skia m124 Windows x64 package
- `_deps\ninja` - Local Ninja executable
- `_downloads` - Download cache

## Build

```bat
build.bat
```

The executable is generated at:

```text
_build\aseprite\bin\aseprite.exe
```

`build.bat` auto-detects Visual Studio 2022 through `vswhere`, uses local Ninja and Skia, and configures CMake if `_build\aseprite\build.ninja` does not exist.

## VS Code Development

Open this folder in VS Code:

```text
_src\aseprite
```

Recommended extensions:

- C/C++
- CMake Tools
- CMake
- clangd, optional

After the first build, code navigation can use:

```text
_build\aseprite\compile_commands.json
```

For Microsoft C/C++ extension, set:

```json
{
  "C_Cpp.default.compileCommands": "F:/dev-work/c/aseprite-main/_build/aseprite/compile_commands.json"
}
```

## Versioning Note

`_src\aseprite` is a separate Git repository, tracked by this wrapper as a submodule. Source changes must be committed inside `_src\aseprite` first:

```bat
cd _src\aseprite
git add .
git commit -m "Describe Aseprite source change"
git push
```

Then commit the updated submodule pointer in this outer workspace:

```bat
cd ..\..
git add _src\aseprite
git commit -m "Update Aseprite source pointer"
git push
```

This keeps every machine on the same Aseprite source revision after clone/setup.
