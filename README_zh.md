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

  <b>xmake 的代码格式化扩展包</b><br/>
  <i>基于 clang-format 并行格式化工程里的所有源码</i><br/>
</div>

## 简介 ([English](/README.md))

这个扩展包提供 `xmake format` 命令：

| 载荷 | 提供什么 |
| --- | --- |
| `plugins/format` | `xmake format` 命令，基于 clang-format 格式化目标的源文件 |

它不是靠脚本去遍历目录，而是精确地格式化目标真正拥有的那些文件，所以生成的代码和目标之外的
第三方源码不会被误伤。

- 格式化指定目标的 c/c++/objc/objc++/cuda 源文件和头文件。
- 并行执行 clang-format，可以通过 `-j` 指定并行度。
- 如果主机上没有 `clang-format`，会自动从 [xmake-repo](https://github.com/xmake-io/xmake-repo) 安装。
- 支持从常见的代码风格生成 `.clang-format` 配置文件。

> 它原本是 xmake 的内置插件，内置插件现在已经废弃，请改用这个扩展包。

## 安装

这个插件以 xmake 扩展包（addon）的方式分发，直接通过名字安装，会从 [xmake-repo](https://github.com/xmake-io/xmake-repo) 仓库索引中检索：

```console
$ xmake addon --install format-plugin
```

也可以直接从本仓库安装，支持完整的 git url 和 `github:` 简写：

```console
$ xmake addon --install https://github.com/xmake-addons/format-plugin.git
$ xmake addon --install github:xmake-addons/format-plugin
```

或者从本地目录安装：

```console
$ git clone https://github.com/xmake-addons/format-plugin.git
$ xmake addon --install format-plugin
```

通过 `xmake addon --list` 查看已安装的扩展包，卸载：

```console
$ xmake addon --remove format-plugin
```

## 使用

格式化当前工程的所有默认目标：

```console
$ xmake format
[ 12%]: clang-format.formatting src/main.c
...
[100%]: clang-format formatted 8 files, spent 0.324s
```

格式化指定目标、所有目标或者某个分组：

```console
$ xmake format target1 target2
$ xmake format -a
$ xmake format -g test
$ xmake format --group='benchmark/*'
```

只格式化指定的源文件：

```console
$ xmake format --files=src/main.c
$ xmake format --files='src/*.c' target1
$ xmake format --files='src/**.c|excluded_file.c'
```

只检查格式而不修改文件，通常用于 CI：

```console
$ xmake format --dry-run --error
```

从某个代码风格生成 `.clang-format` 配置，让整个工程共用它：

```console
$ xmake format --create --style=Google
```

## 参数说明

| 参数 | 默认值 | 描述 |
| --- | --- | --- |
| `-s, --style` | `.clang-format` 文件 | 代码风格：`LLVM`、`Google`、`Chromium`、`Mozilla`、`WebKit`，也可以是 `.clang-format` 文件路径 |
| `--create` | | 根据给定风格生成 `.clang-format` 文件 |
| `-n, --dry-run` | | 不修改任何文件，只显示哪些文件会被格式化 |
| `-e, --error` | | 把格式化告警转成错误，通常用于 CI |
| `-j, --jobs` | cpu 核数 | 并行格式化的任务数 |
| `-a, --all` | | 格式化所有目标 |
| `-g, --group` | | 格式化指定分组下的所有目标，支持路径模式匹配 |
| `-f, --files` | | 只格式化给定的源文件 |

也可以直接查看完整的帮助信息：

```console
$ xmake format --help
```

## 联系方式

* 邮箱：[waruqi@gmail.com](mailto:waruqi@gmail.com)
* 主页：[xmake.io](https://xmake.io)
* 社区：[Discord](https://discord.gg/xmake)、[QQ 群](https://jq.qq.com/?_wv=1027&k=5hpwWFv)

## 许可证

基于 [Apache License 2.0](LICENSE.md) 协议开源。
