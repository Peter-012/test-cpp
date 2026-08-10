# Build Guide

> [!NOTE]
> It is preferred to work with Linux Ubuntu as this project was build by the following OS.
> If you do not have Ubuntu, you can use a WSL for Windows and Docker as mentioned in [Docker Setup](#docker-setup)

> [!WARNING]
> This doc will assume your executable name is `main`. If this is incorrect, run whichever executable is in the directory.
> This executable will be the same name as the project name in `CMakeLists.txt`

## Table of Contents

- [Quick Start](#quick-start)
- [Project Setup](#project-setup)
- [Docker Setup](#docker-setup)
    - [Docker Script Arguments](#docker-script-arguments)
- [Dependencies](#dependencies)
    - [Universal Dependencies](#universal-dependencies)
    - [Developer Dependencies](#developer-dependencies)
- [Project Generation](#project-generation)
    - [CMake Script Arguments](#cmake-script-arguments)
    - [Docker Setup and Build Examples](#docker-setup-and-build-examples)
        - [Production Mode](#production-mode)
        - [Dev Mode](#dev-mode)
        - [Test Mode](#test-mode)
        - [Static Analysis Mode](#static-analysis-mode)
        - [Code Coverage Mode](#code-coverage-mode)
    - [Supported OS For Building](#supported-os-for-building)
- [CI/CD](#cicd)
    - [Unit Tests](#unit-tests)
    - [Static Analysis](#static-analysis)
    - [Code Coverage](#code-coverage)
    - [Release Matrix](#release-matrix)
    - [Documentation](#documentation)
    - [Formatting](#formatting)
- [Memory Sanitizer](#memory-sanitizer)
- [Generating Documentation](#generating-documentation)
- [Releasing for Distribution](#releasing-for-distribution)

## Quick Start

> [!NOTE]
> It is recommended to follow the [Docker Setup](#docker-setup) guide for the fastest and easiest setup.

There are some commands to get you starting with building this project.

```
cmake -G "Unix Makefiles" ..            # Linux
cmake -G "Visual Studio 16 2019" ..     # Windows
cmake -G "Xcode" ..                     # macOS
```

The following is an example of building and running the program for Linux and the `Unix Makefiles` generator:

```
mkdir build && cd build
cmake ..
make
./src/main
```

More information on building can be found on [Project Generation](#project-generation)
Examples of building can be found on [Docker Setup and Build Examples](#docker-setup-and-build-examples)

## Project Setup

> [!NOTE]
> The following are commands for Linux. Please do similar tasks for your OS if needed.

This project has custom scripts that makes task easier for tools like Docker, CMake, and different CI Tools.

Provide the following permissions for the following directories:

```
chmod u+x script/run/*
chmod u+x ci/*
```

## Docker Setup

This step is optional but highly recommended for a quick and easy setup. This method uses a custom dockerfile that installs all dependencies automatically either for production use or for a development environment.

If you decide not to use docker for the setup, please go to [Dependencies](#dependencies) to download the needed dependencies for your OS.

> [!WARNING]
> WSL is needed for Windows users when using Docker with `Linux Containers`

Run the following to install the needed dependencies in a docker container:

```
./script/run/docker.sh
```

More details on the different pre-installed dependencies can be found in [Dependencies](#dependencies).

### Docker Script Arguments

The following are common arguments for the `docker.sh` custom script:

- `"" | -p | --prod` - Only core dependencies are installed [Universal Dependencies](#universal-dependencies)
- `-d | --dev` - All tools installed for debugging the project [Developer Dependencies](#developer-dependencies)
- `-h | --help` - A guide on the different arguments supported for this script

## Dependencies

> [!NOTE]
> If you are using docker to set up this project [Docker Setup](#docker-setup), you can skip this section.

### Universal Dependencies

The following packages must be installed for any OS:

- [CMake](https://cmake.org/download/)
- [uv](https://docs.astral.sh/uv/getting-started/installation/)

### Developer Dependencies

The following packages are developer tools for the `Linux OS`:
- gdb - For debugging
- clang-tidy - For static analysis
- clang-format - For formatting
- gcovr - For code coverage
- valgrind - For memory leak checks
- perf - For profiling (performance measurements)

## Project Generation

Run the following to build the project with the CMake `Ninja` generator:

```
./script/run/make.sh
```

### CMake Script Arguments

The following are common arguments for the `make.sh` custom script:

- `-p | --prod` - (Default) Optimize project and remove debugging code
- `-d | --dev` - Run with all debug settings
- `-t | --test` - Used for unit testing with GTest
- `-h | --help` - A guide on the different arguments supported for this script

### Docker Setup and Build Examples

#### Production Mode

 Uses the most optimized compiler settings and least installed dependencies for docker container.

```
./script/run/docker.sh
./script/run/make.sh
./build/src/main
```

#### Dev Mode

Use debug compiler settings and all developer dependencies as tools for continuous development. (eg. `GDB`)

```
./script/run/docker.sh -d
./script/run/make.sh -d
gdb ./build/src/main
```

#### Test Mode

Use debug compiler settings and compile with `GoogleTest` for unit testing.

```
./script/run/docker.sh -d
./script/run/make.sh -t
gdb ./build/tests/main-test
```

#### Static Analysis Mode

Use debug compiler settings and compile using [Test Mode](#test-mode).

> [!NOTE]
> If you are using the `build/compile_commands.json` for (eg. LSP for Neovim), note that this feature will be disabled when running in static analysis mode.

```
./script/run/docker.sh -d
./script/run/make.sh --tidy
./ci/static-analysis.sh
```

#### Code Coverage Mode

Use debug compiler settings, install `gcovr`, and compile using [Test Mode](#test-mode). The script will automatically build and run the test executable before letting you run the code covereage script `coverage.sh`.

> [!NOTE]
> If you are using the `build/compile_commands.json` for (eg. LSP for Neovim), note that this feature will be disabled when running in code coverage mode.

```
./script/run/docker.sh -d
./script/run/make.sh --gcovr
./ci/coverage.sh
```

### Supported OS For Building

The following are tested with GitHub Actions CI:
- Linux (g++)
- Linux (clang++)
- Linux (Ninja)
- macOS (AppleClang)
- macOS (Ninja)
- Windows (MSVC)
- Windows (Ninja)

## CI/CD

This project uses GitHub Actions to automate the CI/CD process (Continuous Integration and Continuous Delivery/Deployment).

The following is an overview for every workflow in GitHub Actions:

### Unit Tests

Run GoogleTest for all supported OS (Windows, macOS, and Linux) for both Release and Debug build types. Checks for any build and test errors across different compilers (eg. clang++ and g++) with their different versions.

### Static Analysis

Run static analysis using `clang-tidy` with Linux. Will throw workflow error when clang-tidy catches an issue.

### Code Coverage

Run code coverage using `gcov` and `gcovr` (a python package) using Linux. Will throw workflow error when gcovr detects a code covereage of less than 80%.

### Release Matrix

Distribute project executable with support of Windows, macOS and Linux using `CPack`. Read [Releasing For Distribution](#releasing-for-distribution) for more details.

### Documentation

Auto generate C++ project documentation using `doxygen` and publish the generated html to GitHub Pages. Read [Generating Documentation](#generating-documentation) for more details.

### Formatting

This project uses `clang-format` and the `ci/format.sh` script for formatting .cpp and .h files. If you wish to format, run the script when no files are modified since your last git commit.

After running the script, your files will automatically apply the formatted fixes. Uses git `diff` to view the changes again and `git restore <file>` if you would like to revert changes.

```
./ci/format.sh
```

## Memory Sanitizer

This project uses `Valgrind` which is installed by default if you are using the Docker image provided with this project.

## Generating Documentation

This project uses doxygen for managing automated C++ documentation. The only requirement is to use the needed doxygen syntax during project developement.

To publish documentation, the use of GitHub Actions will manage the creation and publishing of your documentation to a generated GitHub Pages website. The script also uses `Just the Docs` and `Jekyll` for managing markdown files and publishing them to github pages. 

All documentation is located in the `docs` directory. The generated C++ documentation by doxygen is managed by GitHub Actions and located in the `build/doxygen` directory.

## Releasing for Distribution

When creating a new release, GitHub Action will have a CI/CD process that reviews your code and prepares it for distribution. Just create a new tag with the new version number and fill in the details (but leave the binary files blank). The CI/CD runners will mange the publishing of your program using CPack (a packaging tool from CMake) and makes sure that the executable works in Windows, macOS, and Linux. For local project distribution, output is located in `build/bin` after running `CPack` in build directory.

The following are created for each OS in the releases tab:

- Windows: `.exe`
- macOS `.dmg`
- Linux: `.deb` and `.tar.gz`
