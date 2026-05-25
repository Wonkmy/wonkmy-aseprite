# Wonkmy Aseprite Workspace

This repository is a lightweight Windows workspace for building and modifying Aseprite.

It intentionally does not commit downloaded dependencies, build outputs, or the cloned Aseprite source tree. Run `setup.bat` after cloning to recreate the local workspace.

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

- `_src\aseprite` - Aseprite source clone with submodules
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

`_src\aseprite` is ignored by this wrapper repository because it is a full upstream source clone and can be large. If you want to version your Aseprite source modifications, point `_src\aseprite` to your own Aseprite fork and commit changes inside that nested repository.
