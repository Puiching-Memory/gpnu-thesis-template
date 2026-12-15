# 广东技术师范大学本科毕业论文（设计）LaTeX 模板

这是一个**按毕业年份区分格式规范**的广东技术师范大学本科毕业论文（设计）非官方 LaTeX 模板，支持 **2027 届起执行的新版规范（2026 年版）** 与 **2024–2026 届沿用的旧版规范（2019 版手册）** 一键切换，并内置理工/外语类与文经管法类排版、论文/设计模式、双导师封面以及校级抽检盲审匿名模式。

## 支持的年份与类选项

在 `main.tex` 中通过 `\documentclass[...]{gpnu-thesis}` 指定届别与排版选项（默认 `year=2027,thesis,stem`）：

```tex
% 2027 届本科毕业论文（理工/外语类，默认）
\documentclass[year=2027,thesis,stem]{gpnu-thesis}

% 2027 届本科毕业设计（理工类；封面与偶数页眉自动改为“本科毕业设计”，不留括号）
\documentclass[year=2027,design,stem]{gpnu-thesis}

% 2027 届本科毕业论文（文经管法类）
\documentclass[year=2027,thesis,arts]{gpnu-thesis}

% 2027 届校级抽检盲审送审版（隐去封面个人信息与致谢）
\documentclass[year=2027,thesis,stem,blind]{gpnu-thesis}

% 2026 届及以前（2019 版手册，适用于 2024–2026 届）
\documentclass[year=2026,stem]{gpnu-thesis}
```

| 选项 | 可选值 | 说明 |
| --- | --- | --- |
| `year` | `2027`（默认）、`2026`、`2025`、`2024` | 自动加载 `specs/gpnu-spec-<year>.def`（2024/2025 届沿用 2026 模块）；详细差异见 [docs/年份格式差异总览.md](docs/年份格式差异总览.md) |
| `type` | `thesis`（默认）、`design` | 2027 届新版要求封面与偶数页眉据实选择“本科毕业论文”或“本科毕业设计”，不保留括号 |
| 学科类别 | `stem`（默认）、`arts` | 理工/外语类数字编号（`1 / 1.1 / 1.1.1 / 1.1.1.1`）或文经管法类中文编号（`一、 / （一） / 1.`） |
| `blind` | 开关项 | 校级抽检匿名模式：清空封面学院/专业/姓名/学号/导师与 PDF 作者、保留空白声明页、自动隐藏致谢；正文可用 `\blindhide[替代]{原文}` |
| `draftfonts` | 开关项 | 缺少宋体/黑体/Times New Roman 时采用 Fandol 与 TeX Gyre Termes 草稿编译（**正式提交务必移除**） |
| `duplexblank` | 开关项 | 仅 2027 模式按需启用：若需整本双面打印，在正文前自动补一页空白页对齐纸张正面 |
| `manualbib` | 开关项 | 可选切回零 BibTeX 手工模式（直接维护 `backmatter/references.tex`）；默认使用 BibTeX + `backmatter/references.bib` |

> **如何开始使用**：点击仓库右上角 **Use this template** 创建自己的**私有仓库**（推荐，避免论文公开），或点击 **Code → Download ZIP** 下载模板压缩包。

## 三步开始

1. 在 `main.tex` 第 12 行按届别、论文/设计类型和学科类别调整 `\documentclass[...]{gpnu-thesis}`，并修改 `thesis-info.tex` 中的题目、学院全称（完整清单可查阅 [docs/学院全称参考表.md](docs/学院全称参考表.md)）、专业全称、姓名、学号、指导教师（双导师可启用 `supervisor-ext`）和日期。
2. 填写 `frontmatter/abstract-cn.tex`、`frontmatter/abstract-en.tex`、`chapters/` 中的章节、`backmatter/references.bib`（可直接粘贴知网/Google Scholar/Zotero 导出的 BibTeX 条目）以及致谢与附录。写作声明与使用授权说明（`frontmatter/declaration.tex`）会按所选年份自动套用学校对应届别的统一原文，无需手动改写。
3. 使用 **XeLaTeX** 或 **Tectonic** 编译 `main.tex`：
   - Windows 可执行 `powershell -ExecutionPolicy Bypass -File .\build.ps1`（自动按 `latexmk` → `xelatex`+`bibtex` → `tectonic` 检测，也支持 `-Engine tectonic` 指定引擎）；
   - macOS/Linux 可执行 `sh build.sh`（同样自动检测三类引擎，支持 `sh build.sh tectonic`）；
   - 手动运行 `latexmk -xelatex main.tex` 或轻量单文件引擎 `tectonic main.tex`（推荐 **Tectonic 0.17+**；0.15 及更早版本的内置 BibTeX 引擎存在已知缺陷，不建议用于默认 `.bib` 模式）；
   - VS Code（LaTeX Workshop）已内置 `XeLaTeX (latexmk)`、`XeLaTeX -> BibTeX -> XeLaTeX x 2` 与 `Tectonic` 三套构建方案；
   - 在线平台（如 Overleaf）请将编译器设为 **XeLaTeX**、主文件设为 `main.tex`。

建议使用包含完整中文支持的 TeX Live、MiKTeX 或轻量级单文件编译器 **Tectonic 0.17+**（无需安装数 GB TeX Live，自动按需缓存宏包并内置 BibTeX）。模板随包内置 `gbt7714 v3.1.2`（`gbt7714-2025-numeric.bst` 与 `gbt7714-2005-numeric.bst`），所需宏包：`ctex`、`fontspec`、`kvoptions`、`etoolbox`、`keyval`、`geometry`、`setspace`、`graphicx`、`amsmath`、`amssymb`、`booktabs`、`array`、`longtable`、`caption`、`subcaption`、`xcolor`、`listings`、`float`、`algpseudocode`、`enumitem`、`footmisc`、`fancyhdr`、`natbib`、`url`、`hyperref`、`bookmark`（如需零 BibTeX 编译，可启用 `manualbib` 类选项）。

## 字体要求

正式输出需要系统中安装可合法使用的 **宋体（SimSun）、黑体（SimHei）、Times New Roman**（Windows 通常自带；本模板不分发商业字体）。缺少字体时编译会明确报错；编写草稿阶段可临时加上 `draftfonts`，正式提交前务必回到具备上述字体的环境并去掉 `draftfonts` 重新编译。

## 目录结构

| 路径 | 用途 |
| --- | --- |
| `main.tex` | 选择届别与选项、组织论文装订顺序 |
| `thesis-info.tex` | 封面、页眉与双导师/密级等元数据 |
| `gpnu-thesis.cls` | 核心类文件：选项解析、字体加载与通用接口 |
| `gbt7714.sty`、`gbt7714-*-numeric.bst` | 随包附带的上游 `gbt7714 v3.1.2`（2025/2005 双版国标 BibTeX 样式） |
| `specs/gpnu-spec-2027.def` | 2027 届起（2026 年新版《撰写规范与编排要求》）独立版式模块 |
| `specs/gpnu-spec-2026.def` | 2024–2026 届（2019 版《毕业设计（论文）手册》）独立版式模块 |
| `frontmatter/` | 声明授权入口（按年自动渲染）、中英文摘要 |
| `chapters/` | 论文正文各章示例 |
| `backmatter/` | 参考文献数据库 `references.bib`（默认 BibTeX，含 12 类示范）、手工备用 `references.tex`、致谢、可选附录 |
| `assets/` | 2027 新版与 2026 旧版校徽校名图片 |
| `supplementary/` | 外文资料译文填写骨架（按学院要求归档） |
| `docs/学院全称参考表.md` | 广东技术师范大学全部教学单位现用全称与 2026 更名对照表 |
| `docs/理工常用组件范例.md` | 并排子图、跨页续表、算法伪代码、代码清单与多行公式范例 |
| `docs/年份格式差异总览.md` | 2024–2027 届全部排版与政策差异及新增年份扩展方法 |
| `docs/specs/<年份>/` | 各届《要求对照与提交检查.md》与学校官方原始依据文件 |
| `docs/编译验证.md` | 多年份、多模式实测编译与 PDF 校验记录 |
| `LICENSE` | 本模板代码所采用的 MIT 开源协议 |

## 常用写作命令

- **多级标题**：使用 `\chapter`、`\section`、`\subsection` 自动编号；2027 届理工类第四层支持直接使用 `\subsubsection{...}`（生成 `1.1.1.1`，不进目录），也兼容 `fourthlevel` / `fifthlevel` 环境。
- **图表与公式**：图注用 `\figurenote{...}`（置于 `\caption` 之上），表注用 `\tablenote{...}`；图题/表题编号紧贴（`图2.1`、`表3.1`），与正文交叉引用一致；2027 届三线表自动采用规范线宽（顶/底线 1.5 磅、栏目线 0.75 磅），公式编号及 `\eqref` 自动使用全角圆括号 `（2.1）` / `（A.1）`，附录图表按 `图A.1`、`表A.1` 带点编号（2026 模式保持无点编号与半角括号）。
- **跨页三线续表**：需要跨页的长表可使用内置 `thesislongtable` 环境（自动在续页重复表头并居中标注 `续表X.X`）：
  ```tex
  \begin{thesislongtable}{lcc}{多页实验数据表}{tab:long}{参数 & 指标一/\% & 指标二/ms}
    样本 A & 12.3 & 45.6 \\
  \end{thesislongtable}
  ```
- **理工常用组件（并排子图 / 算法伪代码 / 代码清单）**：已预置 `subfigure`、`algorithm` + `algpseudocode`（按章编号 `算法X.X`）与黑白打印友好的 `thesiscode` 代码环境（按章编号 `代码X.X`），完整复制即用范例见 [docs/理工常用组件范例.md](docs/理工常用组件范例.md)。
- **参考文献引用（默认 BibTeX，自动按首次引用顺序排号与压缩）**：
  - 将文献条目放入 `backmatter/references.bib`（支持从知网、Google Scholar、Zotero 直接导出 BibTeX），`year=2027` 自动套用 `gbt7714-2025-numeric`，`year=2026` 自动套用 `gbt7714-2005-numeric`；
  - 单篇引用：`\cite{gbt7714}` → `^[1]`
  - 多篇引用（自动排序，≥3 篇连续自动压缩）：`\cite{k1,k2}` → `^[1,2]`，`\cite{k1,k2,k3}` → `^[1-3]`
  - 带页码引用（GB/T 7714—2025 直接引文要求）：`\cite[15-18]{gbt7714}` → `^[1]15-18`
  - 行内引用：`\inlinecite{gbt7714}` → `[1]`；向下兼容旧命令 `\thesiscite`；若不想使用 BibTeX，添加 `manualbib` 类选项即可切回手工维护 `backmatter/references.tex`。
- **盲审匿名脱敏**：启用 `blind` 选项后，封面与致谢自动脱敏；正文中涉及个人或指导教师姓名处可写作 `\blindhide[某某]{张三}`。

## 打印、查重与提交提醒

- **打印方式**：
  - **2027 届（`year=2027`）**：A4 纵向、100% 实际大小，**前置部分（封面、声明、中英文摘要、目录）单面打印，正文至附录双面长边翻转打印**。模板默认不在正文前插入空白页，既方便分两段打印，也避免知网 PDF 终稿出现多余空白页；若需整本双面打印，添加 `duplexblank` 选项即可。
  - **2026 届及以前（`year=2026`）**：A4 纵向、整本双面长边翻转打印，正文前按需自动补空白页对齐正面。
- **签名与查重/AIGC**：声明与授权页打印后须由作者与导师用**黑色签字笔**手写签名；2027 届起全员须同时通过重复率检测（< 30%，优秀论文 ≤ 20%）与 AIGC 检测（AI 特征值 < 30%），依规使用 AI 工具须在研究方法或附录中如实披露。
- **版本更新说明**：通过 GitHub 模板创建的私有仓库不会自动同步上游更新；若后续修复了 `.cls` 或新增了年份规范，只需从本模板仓库拉取最新的 `gpnu-thesis.cls` 与 `specs/` 目录覆盖即可。

## 开源协议与声明

- 本模板自研的 LaTeX 类文件、规范模块、脚本与说明文档采用 [MIT License](LICENSE) 开源许可。
- 随包附带的未修改上游文件 `gbt7714.sty`、`gbt7714-2025-numeric.bst` 与 `gbt7714-2005-numeric.bst` 来自 [zepinglee/gbt7714-bibtex-style](https://github.com/zepinglee/gbt7714-bibtex-style)（`v3.1.2`，Copyright © 2016–2026 Zeping Lee），遵循 [LPPL-1.3c](https://www.latex-project.org/lppl.txt) 许可协议。
- `assets/` 中的校徽校名图片及 `docs/specs/*/原始依据/` 中的规范与模板文件来源于广东技术师范大学官方公开材料，其版权与视觉标识权利归学校所有，本模板不主张相关权利。
- 本模板为非官方实现，提交前请对照对应年份的 `docs/specs/<年份>/要求对照与提交检查.md` 逐项核验，并以所在学院本届备案细则为准。
