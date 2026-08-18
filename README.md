<div align="center">
  <a href="https://xmake.io">
    <img width="160" height="160" src="https://xmake.io/assets/img/logo.png">
  </a>

  <h1>format-plugin</h1>

  <div>
    <a href="https://github.com/xmake-addons/format-plugin/blob/main/LICENSE.md">
      <img src="https://img.shields.io/github/license/xmake-addons/format-plugin.svg?colorB=f48041&style=flat-square" alt="license" />
    </a>
    <a href="https://xmake.io/about/sponsor.html">
      <img src="https://img.shields.io/badge/donate-us-orange.svg?style=flat-square" alt="Donate" />
    </a>
  </div>

  <b>A code formatting addon for xmake</b><br/>
  <i>Format all the source files of your project with clang-format, in parallel</i><br/>
</div>

## Introduction ([中文](/README_zh.md))

This addon provides the `xmake format` command:

| Payload | What it provides |
| --- | --- |
| `plugins/format` | the `xmake format` command, it formats the source files of your targets with clang-format |

Instead of collecting the files with a shell script, it formats exactly the files which your
targets own, so the generated files and the third-party sources outside of your targets are
never touched.

- Formats the c/c++/objc/objc++/cuda sources and the headers of the given targets.
- Runs clang-format in parallel, `-j` jobs at a time.
- Installs `clang-format` from [xmake-repo](https://github.com/xmake-io/xmake-repo) if it is not found on your host.
- Creates a `.clang-format` file from a well-known coding style.

> It was a builtin plugin of xmake before, the builtin one is deprecated now, please use this addon.

## Installation

This plugin is distributed as an xmake addon, install it by name and it will be resolved
from the [xmake-repo](https://github.com/xmake-io/xmake-repo) index:

```console
$ xmake addon --install format-plugin
```

Or install it directly from this repository, either with the full git url or the `github:` shortcut:

```console
$ xmake addon --install https://github.com/xmake-addons/format-plugin.git
$ xmake addon --install github:xmake-addons/format-plugin
```

Or install it from a local clone:

```console
$ git clone https://github.com/xmake-addons/format-plugin.git
$ xmake addon --install format-plugin
```

You can list all the installed addons with `xmake addon --list`, and remove this one with:

```console
$ xmake addon --remove format-plugin
```

## Usage

Format all the default targets of the current project:

```console
$ xmake format
[ 12%]: clang-format.formatting src/main.c
...
[100%]: clang-format formatted 8 files, spent 0.324s
```

Format the given targets, all the targets, or a target group:

```console
$ xmake format target1 target2
$ xmake format -a
$ xmake format -g test
$ xmake format --group='benchmark/*'
```

Format the given source files only:

```console
$ xmake format --files=src/main.c
$ xmake format --files='src/*.c' target1
$ xmake format --files='src/**.c|excluded_file.c'
```

Check the formatting without changing anything, e.g. in your CI:

```console
$ xmake format --dry-run --error
```

Create a `.clang-format` file from a coding style, so the whole project shares it:

```console
$ xmake format --create --style=Google
```

## Options

| Option | Default | Description |
| --- | --- | --- |
| `-s, --style` | the `.clang-format` file | The coding style: `LLVM`, `Google`, `Chromium`, `Mozilla`, `WebKit`, or the path of a `.clang-format` file |
| `--create` | | Create a `.clang-format` file from the given style |
| `-n, --dry-run` | | Do not make any changes, just show the files which would be formatted |
| `-e, --error` | | Turn the formatting warnings into errors, it is useful in the CI |
| `-j, --jobs` | the cpu cores | The number of the parallel format jobs |
| `-a, --all` | | Format all the targets |
| `-g, --group` | | Format all the targets of the given group, it supports the path pattern matching |
| `-f, --files` | | Format the given source files only |

You can also see the full help with:

```console
$ xmake format --help
```

## Contacts

* Email: [waruqi@gmail.com](mailto:waruqi@gmail.com)
* Homepage: [xmake.io](https://xmake.io)
* Community: [Discord](https://discord.gg/xmake)

## License

Licensed under the [Apache License 2.0](LICENSE.md).
