# Installing the Program

## Table of Contents

- [Linux Installation](#linux-installation)
    - [.deb (Ubuntu or Debian)](#deb-ubuntu-or-debian)
    - [.tar.gz (Compressed Archive)](#targz-compressed-archive)
- [Windows Installation](#windows-installation)
- [macOS Installation](#macos-installation)

## Linux Installation

Linux supports `.deb` and `.tar.gz` files for installation.

### .deb (Ubuntu or Debian)

> [!NOTE]
> This is mainly for Unbuntu and Debian users. If you do not have these OS, use the .tar.gz instead.

Install the .deb file by going to the .deb installation and using the following command:

```
apt install ./{PACKAGE_NAME}.deb
```

To use, run the following:

```
./{PACKAGE_NAME}
```

To uninstall, run the following:

> [!NOTE]
> The PACKAGE_NAME must be in lowercase.

```
apt remove {PACKAGE_NAME}
```

These are optional commands after uninstalling:

```
apt purge {PACKAGE_NAME}
apt autoremove
```

### .tar.gz (Compressed Archive)

Install the .tar.gz file by going to the .tar.gz installation and using the following command:

```
tar -xzvf {PACKAGE_NAME}.tar.gz
```

To use, navigate into the `bin` directory and run the following:

```
./{PACKAGE_NAME}
```

To uninstall, just remove the directory with `rm -rf`

## Windows Installation

Windows supports `.exe` files for installation. Just double click on the executable and follow the prompts to install the program. When fully installed, you can savely delete the .exe file that you downloaded from releases.

To run, navigate to the installed executable in `bin` and type out the filename to run. 

To uninstall, use the uninstall executable located within the installed directory.

## macOS Installation

macOS supports `.dmg` files for installation. Just double click on the .dmg to mount then follow the prompts to install the program. One of the prompts will be to drag and drop the program `.app` file located in the `bin` directory to the applications directory. When fully installed, you can safely unmount and delete the .dmg file.

To run, navigate to the installed executable `cd /application/` and type out `./{PACKAGE_NAME}` to run. 

If you cannot run due to a security issue, navigate to `Settings / Privacy & Security` and set `Allow applications downloaded from` to `App Store and identified developers`.
You will then see the application name on the Privacy & Security Settings. Click on `Allow Anyways` to give permissions. When re-running the program, you will see the same security issue but with an additional option to `Open` the application. Click `Open` to allow execution of the program for the future.

To uninstall, unmount the .dmg then move the program from the applications directory to the trash. You can also go to the Library directory to remove any leftover files from the project.
