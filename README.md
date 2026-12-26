# TMSU Chocolatey Package

This repository contains the Chocolatey package source for the Windows native build of [TMSU](https://github.com/Foadsf/TMSU) (forked from [oniony/TMSU](https://github.com/oniony/TMSU)), a command-line tool for tagging your files.

## Build

To build the package locally, run:

```powershell
choco pack
```

## Install

To install the locally built package, use:

```powershell
choco install tmsu -s .
```
