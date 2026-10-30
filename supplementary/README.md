# 外文译文与原文

所提供管理办法 PDF 第 8 页要求：结合课题阅读 2–3 篇外文资料，完成 3000 汉字以上译文，答辩前将毕业论文、译文、外文原文装订成册一并上交。具体分册、位置和电子上传方式按学院要求。

若学院要求在同一个 PDF 后合订，可在 main.tex 的 `\end{document}` 之前加入：

```tex
\thesisunnumberedchapter{外文资料译文}
\input{supplementary/translation}
```

外文原文若已有 PDF，可在 main.tex 的 `\begin{document}` 之前加入 `\usepackage{pdfpages}`，再在译文之后加入：

```tex
\includepdf[pages=-,pagecommand={\thispagestyle{empty}}]{supplementary/original.pdf}
```

`original.pdf` 需自行放入本目录。原文页保持原始外观，上例不叠加论文页码；如学院要求合订件连续页码，可使用 `pagecommand={\thispagestyle{thesis}}`，并逐页检查页眉页码是否遮挡原文。原文纸型与缩放也需要检查。

本模板未捏造外文原文或译文，没有默认把占位译文合入正文。译文来源、作者、题名、发表信息应填写完整。
