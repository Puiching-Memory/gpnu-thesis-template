# 广东技术师范大学本科毕业设计（论文）LaTeX 模板

这是依据所提供的 `4.毕业论文（设计）相关表格.zip` 制作的非官方模板。默认适用于电子与信息学院等理工科论文；另提供文经管法类编号选项。正文、图表、目录、页眉和页码由模板统一排版。

## 三步开始

1. 解压本模板到自己的论文目录，修改 `thesis-info.tex` 中的题目、院别、专业、姓名、学号、指导教师和日期。
2. 填写 `frontmatter/abstract-cn.tex`、`frontmatter/abstract-en.tex` 和 `chapters/` 中的章节，修改 `backmatter/` 中的参考文献、致谢、附录。所有【待填写】、英文方括号提示及排版示例均应替换。
3. 用 **XeLaTeX** 编译 `main.tex`。优先运行 `latexmk -xelatex main.tex`；Windows 也可右键通过 PowerShell 运行 `build.ps1`，或在模板目录执行 `powershell -ExecutionPolicy Bypass -File .\build.ps1`。macOS/Linux 执行 `sh build.sh`。编译结果为 `main.pdf`，随包附有已编译的示例。

建议使用包含中文支持的完整 TeX Live 或 MiKTeX。使用其他精简安装时，按编译日志补装依赖。本模板需要 ctex、fontspec、geometry、setspace、graphicx、amsmath、amssymb、booktabs、array、longtable、caption、enumitem、footmisc、fancyhdr、hyperref、bookmark、etoolbox。无需 BibTeX 或 Biber。

## 字体与在线编辑

正式输出需要系统中安装可合法使用的 **宋体（SimSun）、黑体（SimHei）、Times New Roman**。Windows 通常已有这些字体；缺少字体时模板会明确报错。模板不分发商业字体。

若在线平台或 macOS/Linux 暂无这些字体，可把 `main.tex` 第四行改为 `\documentclass[stem,draftfonts]{gpnu-thesis}`，采用 Fandol 和 TeX Gyre Termes 进行草稿编写。**草稿替代字体不满足手册指定字体要求**，正式提交应回到具备所需字体的环境，去掉 `draftfonts` 后重新编译。在线平台选择 XeLaTeX 和 `main.tex` 为主文件。

## 文件在哪里

| 文件 | 用途 |
| --- | --- |
| `main.tex` | 装订顺序、增删章节、选择学科类型 |
| `thesis-info.tex` | 封面与题目信息 |
| `frontmatter/` | 写作声明及授权、中英文摘要 |
| `chapters/` | 论文正文，按需新增章节 |
| `backmatter/references.tex` | 参考文献及格式提示 |
| `backmatter/acknowledgements.tex` | 致谢 |
| `backmatter/appendix-*.tex` | 可选附录 |
| `supplementary/translation.tex` | 外文资料译文填写骨架，按学院归档安排使用 |
| `figures/` | 放置自己的 PDF、PNG、JPG 图片 |
| `gpnu-thesis.cls` | 集中管理版式，一般无需修改 |
| `docs/要求对照与提交检查.md` | 原始依据、实现说明和提交前检查 |
| `docs/原始依据/` | 所提供压缩包中的手册、Word 示例和管理办法 |
| `docs/编译验证.md` | 本次实际编译与检查记录 |

## 写作示例

新增一章：创建 `chapters/05-your-topic.tex`，写入 `\chapter{章节名称}`，然后在 `main.tex` 的参考文献之前增加 `\input{chapters/05-your-topic}`。使用 `\section`、`\subsection` 生成二、三级标题；不要手动键入章节编号。

插图：

```tex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=.8\textwidth]{figures/your-figure.pdf}
  \caption{不带句末标点的图名}\label{fig:your-figure}
\end{figure}
```

正文引用写作 `图\ref{fig:your-figure}`；公式引用使用 `式\eqref{eq:your-equation}`。示例章节包含表格、公式、页末注和附录用法。图注放在图题之上，表注放在表下。复杂长表可以使用 longtable，但应自行设置重复表头与续表说明，不能直接把跨页表格放入普通 table 环境。

参考文献采用手册明确指定的 **GB/T 7714-2005** 著录方式，保留可直接填写的列表，避免自动切换到另一年份的标准。在 `backmatter/references.tex` 添加 `\thesisbibitem{mykey} 作者. 文献题名[J]. ... .`，正文写 `\thesiscite{mykey}`，会生成带方括号的上标引用。每个键唯一，条目顺序按正文首次引用顺序手动维护。模板仅给出一个真实标准条目演示，**未达到参考文献数量要求**；其他注释只是填写结构，不是真实文献。

特殊字符使用 `\%`、`\_`、`\&`、`\#`；不要使用连续空格调整版式。图片文件名建议使用英文字母、数字和连字符。所有源文件保存为 UTF-8。

## 文科格式

文经管法类将 `main.tex` 的 `stem` 改为 `arts`。一至三级编号改为“一、”“（一）”“1”，一级标题居中，正文换章不强制换页；四、五层列表分别使用“（1）”“1）”。参考文献、致谢与附录仍另页开始。理工科保留默认 `stem`，一至三级编号为“1”“1.1”“1.1.1”，一级标题顶格，每章另页。两种类型都不强制每章从奇数页开始。

## 打印与提交

使用 A4 纵向、双面长边翻转、实际大小（100%），不要“适合页面”缩放。模板已设置镜像页边距，打印机不要再镜像一次。封面、声明、中英文摘要和目录不显示论文页码，绪论起从 1 连续编号到附录。正文前必要时插入一张无页眉页码的空白页，使正文第 1 页位于正面，并保持奇偶页眉与装订方向一致。

写作声明和授权说明请按原文打印后手写签名，使用黑色或蓝黑色签字笔；日期可写答辩日期。封面采用提供的 Word 示例字段与其中校名图片重排；长题目换行可能与 Word 不同，若学院要求使用原封面成品，请以原封面替换打印件并复核双面页序。

中文摘要须写 300–500 字。理工科正文约 8000 字，文科约 10000 字；参考文献普通论文不少于 10 篇、优秀论文不少于 20 篇。管理办法还要求阅读 2–3 篇外文资料、完成 3000 汉字以上译文，并在答辩前将论文、译文和外文原文一并上交。译文和外文原文的合订位置及电子提交方式按学院要求办理；填写骨架与合并方法见 supplementary/README.md。

论文模板不替代任务书、开题报告、中期检查、指导记录、答辩记录及成绩评定表；这些是另行归档的原始表格。也不要把手册末尾《本科优秀毕业设计（论文）选集》的短稿排版要求用于完整学位论文。

本模板基于此次提供的材料，不代表学校已经审定或后续通知不会变化。提交前请按 `docs/要求对照与提交检查.md` 逐项检查，并以学院本届明确要求为准。
