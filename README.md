<div align="center">

# 广东技术师范大学本科毕业论文（设计）LaTeX 模板

依据 **2027 届起执行的新版《本科毕业论文（设计）撰写规范与编排要求（2026 年版）》** 制作的非官方模板  
开箱支持 **理工 / 文科** · **论文 / 设计** · **BibTeX 自动排号（GB/T 7714—2025）** · **校级盲审** · **Tectonic 轻量编译**

[理工示例 PDF](main.pdf) · [文科示例 PDF](docs/文科示例.pdf) · [学院全称表](docs/学院全称参考表.md) · [理工组件范例](docs/理工常用组件范例.md) · [提交前检查清单](docs/specs/2027/要求对照与提交检查.md)

</div>

---

## 效果预览

![2027 届核心排版预览](docs/排版预览.png)

![三线表、并排子图与文科样式预览](docs/更多页面预览.png)

---

## 三步开始写作

### 1. 创建你自己的私有仓库
点击本页右上角 **Use this template → Create a new repository**（强烈建议设为 **Private**，避免论文正文公开），或点击 **Code → Download ZIP** 下载到本地。

### 2. 修改信息与撰写内容
- **切换模式**：打开 [main.tex](main.tex) 第 13 行，按自身情况组合类选项：
  ```tex
  \documentclass[year=2027,thesis,stem]{gpnu-thesis}         % 理工/外语 · 毕业论文（默认）
  \documentclass[year=2027,design,stem]{gpnu-thesis}         % 理工 · 毕业设计（封面与页眉自动切换，无括号）
  \documentclass[year=2027,thesis,arts]{gpnu-thesis}         % 文经管法 · 毕业论文（中文层级编号）
  \documentclass[year=2027,thesis,stem,blind]{gpnu-thesis}   % 校级抽检盲审版（自动隐藏个人信息与致谢）
  ```
- **填写封面**：编辑 [thesis-info.tex](thesis-info.tex)（学院全称可直接在 [学院全称参考表](docs/学院全称参考表.md) 中复制；双导师取消 `supervisor-ext` 注释即可）。
- **撰写正文与文献**：依次填写 `frontmatter/`（中英文摘要；声明与授权页自动生成，无需手改）、`chapters/`（各章正文）与 [backmatter/references.bib](backmatter/references.bib)（直接粘贴知网 / Google Scholar / Zotero 导出的 BibTeX 条目）。

### 3. 一键编译生成 PDF
| 使用环境 | 编译方式 |
| --- | --- |
| **Windows 本地** | 运行 `powershell -ExecutionPolicy Bypass -File .\build.ps1`（自动识别 `latexmk` / `xelatex` / `tectonic`） |
| **macOS / Linux** | 运行 `sh build.sh`（同样自动识别三类引擎） |
| **轻量免装 TeX Live** | 安装单文件编译器 **[Tectonic 0.17+](https://tectonic-typesetting.github.io/)**，直接运行 `tectonic main.tex` |
| **VS Code** | 安装 LaTeX Workshop 插件，内置 `XeLaTeX (latexmk)`、`XeLaTeX -> BibTeX` 与 `Tectonic` 三套方案 |
| **Overleaf 在线** | 左上角 Menu 将 Compiler 设为 **XeLaTeX**、Main document 设为 `main.tex` |

> **字体提醒**：学校要求终稿使用 **宋体（SimSun）、黑体（SimHei）、Times New Roman**（Windows 通常自带）。若在 macOS / Linux / Overleaf 写草稿时缺少这三款字体，可临时加上 `draftfonts` 选项编译，**提交终稿前务必去掉并回到完整字体环境重新编译**。

---

## 日常写作速查

- **引用文献（自动排序与压缩）**：正文写 `\cite{key}` → `^[1]`，多篇 `\cite{k1,k2,k3}` → `^[1-3]`，直接引文带页码 `\cite[15-18]{key}` → `^[1]15-18`（符合 GB/T 7714—2025）；不想用 BibTeX 可加 `manualbib` 选项手工维护 [references.tex](backmatter/references.tex)。
- **图表与公式**：图注 `\figurenote{...}`（放在 `\caption` 上方），表注 `\tablenote{...}`；图题/表题紧贴编号（`图2.1`、`表3.1`），公式与 `\eqref` 自动使用全角圆括号 `（2.1）`。
- **理工常用组件**：已内置 **并排子图（`subfigure`）**、**跨页三线续表（`thesislongtable`）**、**算法伪代码（`algorithm`）** 与 **黑白打印友好代码清单（`thesiscode`）**，复制即用代码见 [理工常用组件范例](docs/理工常用组件范例.md)。
- **盲审脱敏**：加 `blind` 选项自动脱敏封面、声明与致谢；正文中提到姓名或导师时写 `\blindhide[某某]{张三}` 即可一键隐藏。

---

## 打印与提交避坑

1. **单双面打印**：2027 届规范要求 **A4 纵向、100% 实际大小、前置部分（封面/声明/中英文摘要/目录）单面打印，正文至附录双面长边翻转打印**；若学院要求整本双面打印，在类选项中加上 `duplexblank` 即可自动在正文前补齐空白页。
2. **手写签名**：声明与授权页打印后须由本人与指导教师使用**黑色签字笔**手写签名。
3. **查重与 AIGC**：文字复制比 < 30%（优秀 ≤ 20%）且 AI 特征值 < 30%；依规使用 AI 工具须在研究方法或附录中如实披露。

---

## 更多文档与二次开发

- [docs/学院全称参考表.md](docs/学院全称参考表.md) —— 核对自学校官网的全部 26 个教学单位现用全称及近年更名对照
- [docs/理工常用组件范例.md](docs/理工常用组件范例.md) —— 子图、跨页续表、算法伪代码、源代码与多行公式范例
- [docs/specs/2027/要求对照与提交检查.md](docs/specs/2027/要求对照与提交检查.md) —— 2027 届逐项格式映射与提交前自查清单
- [docs/扩展新届别规范指南.md](docs/扩展新届别规范指南.md) —— 2028 届及以后新增 `specs/gpnu-spec-<year>.def` 的接口契约与二次开发指南
- [docs/编译验证.md](docs/编译验证.md) —— 多模式及全类型 BibTeX 实测校验记录

<details>
<summary><b>展开查看：全部类选项、目录结构与依赖宏包</b></summary>

### 全部类选项

| 选项 | 可选值 | 说明 |
| --- | --- | --- |
| `year` | `2027`（默认）或自定义 `<YYYY>` | 自动加载 `specs/gpnu-spec-<year>.def`，便于后续届别无侵入扩展 |
| `type` | `thesis`（默认）、`design` | 据实切换封面与偶数页眉为“本科毕业论文”或“本科毕业设计” |
| 学科类别 | `stem`（默认）、`arts` | 理工/外语数字编号（`1 / 1.1 / 1.1.1 / 1.1.1.1`）或文经管法中文编号（`一、 / （一） / 1.`） |
| `blind` | 开关 | 校级抽检盲审匿名模式 |
| `draftfonts` | 开关 | 缺系统字体时的草稿替代字体（Fandol + TeX Gyre Termes） |
| `duplexblank` | 开关 | 整本双面打印时在正文前自动补空白页 |
| `manualbib` | 开关 | 切回零 BibTeX 手工参考文献模式（`backmatter/references.tex`） |

### 目录结构

| 路径 | 说明 |
| --- | --- |
| `main.tex` / `thesis-info.tex` | 主入口（选项与装订顺序）与封面元数据 |
| `gpnu-thesis.cls` / `specs/gpnu-spec-2027.def` | 模板核心类与 2027 届独立规范模块 |
| `gbt7714.sty` / `gbt7714-2025-numeric.bst` | 内置上游 `gbt7714 v3.1.2`（GB/T 7714—2025 样式） |
| `frontmatter/` / `chapters/` / `backmatter/` | 声明与摘要、正文各章、`references.bib`、致谢与附录 |
| `assets/` / `figures/` / `supplementary/` | 封面校徽校名、插图目录、外文译文骨架 |
| `docs/` | 学院参考表、组件范例、规范对照、二次开发指南与原始依据 |

### 环境与宏包

推荐 TeX Live、MiKTeX 或 **Tectonic 0.17+**（注：Tectonic 0.15 及更早版本内置 BibTeX 存在已知缺陷，不建议用于默认 `.bib` 模式）。依赖宏包：`ctex`、`fontspec`、`kvoptions`、`etoolbox`、`keyval`、`geometry`、`setspace`、`graphicx`、`amsmath`、`unicode-math`、`booktabs`、`array`、`longtable`、`caption`、`subcaption`、`xcolor`、`listings`、`float`、`algpseudocode`、`enumitem`、`footmisc`、`fancyhdr`、`natbib`、`url`、`hyperref`、`bookmark`。

若后续上游修复了模板或新增了年份规范，只需从本仓库拉取最新的 `gpnu-thesis.cls` 与 `specs/` 覆盖即可。

</details>

---

## 开源协议与声明

- 模板自研代码、脚本与文档采用 [MIT License](LICENSE) 开源；内置的未修改 `gbt7714.sty` 与 `gbt7714-2025-numeric.bst` 来自 [zepinglee/gbt7714-bibtex-style](https://github.com/zepinglee/gbt7714-bibtex-style)（`v3.1.2`，遵循 [LPPL-1.3c](https://www.latex-project.org/lppl.txt)）。
- `assets/` 中的校徽校名图片及 `docs/specs/2027/原始依据/` 中的官方文件版权归广东技术师范大学所有，本模板不主张相关权利。
- 本模板为非官方实现，最终提交请对照 [提交前检查清单](docs/specs/2027/要求对照与提交检查.md) 并以所在学院本届细则为准。
