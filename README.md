<p align="center">
  <a href="https://hawerjamon.github.io/vodka/"><img src="docs/assets/banner.svg" alt="vodka" width="100%"></a>
</p>

<p align="center"><a href="https://hawerjamon.github.io/vodka/"><b>⬆ 使用文档 · Docs</b></a></p>

<div align="center">

# vodka · Windows D3D12 Xbox Series 兼容层

**A compatibility layer that runs an Xbox Series title natively on Windows** — 标题自带 x86-64 代码直接在 CPU 上跑；系统调用由这一层应答，Direct3D 12.X 的命令流与着色器翻译成普通 D3D12 交给显卡。

[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue.svg)](LICENSE)
[![keyword](https://img.shields.io/badge/keyword-vodka-7c3aed?style=flat-square)](https://github.com/hawerjamon/vodka)

</div>

---

## 它是什么

VODKA（原 Clancy）是**在 Windows 上原生运行 Xbox Series（GDK）标题的兼容层**：

- **原生执行**：标题自带 x86-64 代码直接在 CPU 跑
- **系统调用转接**：由兼容层应答
- **D3D12.X → D3D12**：命令流与着色器翻译到你的显卡
- **自备文件**：用你提供的文件（见 NOTICE）
- **Rust 编写**：`crates/` + `apps/` + `launcher/`

## 快速开始

```bash
git clone https://github.com/hawerjamon/vodka
cd vodka
cargo build --release
```

## 目录

| 路径 | 作用 |
|---|---|
| `crates/` | 核心兼容层（Rust workspace） |
| `apps/` · `launcher/` | 应用 / 启动器 |
| `docs/` | 文档 |

## 常见问题

**vodka 是什么？** — Windows 上运行 Xbox Series 标题的 D3D12 兼容层。

**需要什么？** — 你自己的游戏文件（见 NOTICE）。

## 许可

GPL-3.0，见 [LICENSE](LICENSE) 与 [NOTICE](NOTICE)。
