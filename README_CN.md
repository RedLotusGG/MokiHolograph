# MokiHolograph

**一个面向科学写作的可配置、多语言 LaTeX 书籍文档类。**

[English](README.md) · [英文用户手册（PDF）](docs/MokiHolograph-manual.pdf)

MokiHolograph 基于标准 LaTeX `book` 文档类开发，提供统一的视觉设计和简洁的配置接口，适用于教材、课程讲义、学术书籍及研究文档。

其核心理念是将内容与排版分离。用户可以通过文档类选项选择语言、字体、版式和视觉风格，同时保留熟悉的 LaTeX 命令和文档结构。

本项目是对 LaTeX 文档类开发的初步探索。更加精细的功能和更具视觉表现力的设计计划在后续版本中推出。

**当前版本：** 0.1（发行候选版）。部分编译引擎及可选宏包组合仍在验证中。

## 主要功能

- **多语言排版：** 支持英语、简体中文、法语、德语和日语，提供数学环境名称及文档标签的本地化。
- **统一的视觉设计：** 四种内置主题配色、自定义主题、三种封面和三种章节标题样式。
- **灵活的字体及版式：** 文本字体和数学字体独立选择，自定义字号、行距、页边距、页眉和页脚。
- **科学写作：** 经典式和盒装式定理环境、自定义数学环境、公式和智能交叉引用。
- **参考文献：** 普通数字型、压缩数字型、上标数字型、作者—年份型及字母型引用方式，并可选用 GB/T 7714 参考文献格式。
- **书籍结构：** 前言、正文、附录、索引、术语表、缩略语表和符号表。

## 快速入门

将 `MokiHolograph.cls` 和全部 `MokiHolograph-*.sty` 文件放在项目根目录下，并创建如下示例文档：

```latex
\documentclass[
    lang=cn,
    theme=blue,
    oneside,
    chapteropen=any
]{MokiHolograph}

\mokibooksetup{
    title={数值计算方法},
    author={你的姓名},
    date={\today}
}

\begin{document}

\maketitle
\frontmatter
\tableofcontents

\mainmatter
\chapter{绪论}

\begin{definition}\label{def:scalar}
标量是只有大小而没有方向的物理量。
\end{definition}

参见\cref{def:scalar}。

\end{document}
```

推荐使用 XeLaTeX 编译。目录和交叉引用可能需要经过多轮编译才能完整显示。

## 安装与编译

### Overleaf

1. 将仓库下载为 ZIP 压缩包并上传至 Overleaf，或者将类文件和全部内部宏包文件上传到已有项目。
2. 创建包含上述示例代码的源文件，将该文件设置为主文档（Main document）。
3. 将编译器设置为 **XeLaTeX** 并重新编译。

用户不需要在导言区逐个加载 `MokiHolograph-*.sty` 内部宏包。

### 本地 LaTeX 环境

建议使用较新的 TeX Live 或 MiKTeX。在项目根目录下运行：

```bash
latexmk -xelatex main.tex
```

如主文档名称不同，请相应修改命令。使用参考文献或索引时，需要安装 Biber 或 MakeIndex；选择 GB/T 7714 参考文献格式时，需要相应的 BibLaTeX 样式文件。字体及语言宏包也需要预先安装。

### 语言与编译器要求

| 语言 | 选项 | 编译要求 |
| --- | --- | --- |
| 英语 | `en` | pdfLaTeX、XeLaTeX 或 LuaLaTeX |
| 简体中文 | `cn` | XeLaTeX 或 LuaLaTeX；CTeX 和 Fandol 字体 |
| 法语 | `fr` | pdfLaTeX、XeLaTeX 或 LuaLaTeX |
| 德语 | `de` | pdfLaTeX、XeLaTeX 或 LuaLaTeX |
| 日语 | `ja` | XeLaTeX 或 LuaLaTeX；日文排版宏包及 Harano Aji 字体 |

上述表格说明设计上的编译器选择，不代表所有配置组合均已完成回归测试。推荐从 XeLaTeX 开始使用。选择 `stix` 或 `pagella` 数学字体时，需要使用 Unicode 编译引擎。

## 配置文档风格

通过文档类选项调整设计，例如：

```latex
\documentclass[
    lang=cn,
    theme=forest,
    font=palatino,
    chapterstyle=geometric,
    theoremstyle=boxed,
    coverstyle=prism,
    layout=compact,
    footerstyle=center
]{MokiHolograph}
```

用户只需要声明希望修改的参数，其余选项采用默认值。完整的选项、默认值和公共接口见用户手册。

例如，中文文档采用上标数字引用及 GB/T 7714-2015 参考文献格式：

```latex
\documentclass[
    lang=cn,
    bibstyle=numeric-super,
    bibformat=gb7714-2015
]{MokiHolograph}
\addbibresource{references.bib}
```

文档语言、数字引用形式及参考文献列表格式是相互独立的选项。在正文中使用 `\cite{key}` 引用文献，在需要打印参考文献的位置使用 `\mokiprintbibliography`。

## 用户手册与示例

- [英文用户手册（PDF）](docs/MokiHolograph-manual.pdf)
- [用户手册 LaTeX 源文件](docs/MokiHolograph-manual.tex)
- [示例文档](main.tex)
- [最小入门示例](examples/minimal.tex)
- [完整功能示例](examples/full-example.tex)
- [示例参考文献数据库](references.bib)

文档类及内部宏包均保留在仓库根目录，方便用户直接在 Overleaf 项目中使用。

## 开发与反馈

MokiHolograph 仍在持续开发中。如果遇到问题，欢迎通过 GitHub Issues 反馈，并附上编译器、TeX 发行版版本、文档类选项、第一条错误信息以及能够复现问题的最小示例。

**作者与维护者：** Moki

## 开源许可证

版权所有 © 2026 Moki。

MokiHolograph 采用
[LaTeX Project Public License 1.3c](LICENSE)
开源许可证。
