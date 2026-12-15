% 广东技术师范大学本科毕业论文（设计）LaTeX 模板（非官方）
% 支持按届别加载不同年份规范模块：
%   year=2027（默认）：依据《本科毕业论文（设计）撰写规范与编排要求（2026年版）》（2027届起执行）
%   year=2026（含 2025/2024）：依据《广东技术师范大学毕业设计（论文）手册》（2019年编印）
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gpnu-thesis}[2026/12/15 v2.0 GPNU undergraduate thesis (multi-year)]

\RequirePackage{kvoptions}
\SetupKeyvalOptions{family=gpnu,prefix=gpnu@opt@}

\DeclareStringOption[2027]{year}
\DeclareStringOption[thesis]{type}
\DeclareBoolOption{arts}
\DeclareComplementaryOption{stem}{arts}
\DeclareBoolOption{blind}
\DeclareBoolOption{draftfonts}
\DeclareBoolOption{duplexblank}
\DeclareBoolOption{manualbib}

% 年份与类型快捷选项
\DeclareVoidOption{2024}{\def\gpnu@opt@year{2024}}
\DeclareVoidOption{2025}{\def\gpnu@opt@year{2025}}
\DeclareVoidOption{2026}{\def\gpnu@opt@year{2026}}
\DeclareVoidOption{2027}{\def\gpnu@opt@year{2027}}
\DeclareVoidOption{thesis}{\def\gpnu@opt@type{thesis}}
\DeclareVoidOption{design}{\def\gpnu@opt@type{design}}

\DeclareDefaultOption{%
  \ClassError{gpnu-thesis}{Unknown option '\CurrentOption'}{%
    Valid options: year=2027|2026|2025|2024, thesis|design, stem|arts, blind, draftfonts, duplexblank, manualbib.}%
}
\ProcessKeyvalOptions*

% 公开与兼容条件开关
\newif\ifgpnuarts
\ifgpnu@opt@arts\gpnuartstrue\else\gpnuartsfalse\fi
\newif\ifgpnudraftfonts
\ifgpnu@opt@draftfonts\gpnudraftfontstrue\else\gpnudraftfontsfalse\fi
\newif\ifgpnublind
\ifgpnu@opt@blind\gpnublindtrue\else\gpnublindfalse\fi
\newif\ifgpnumanualbib
\ifgpnu@opt@manualbib\gpnumanualbibtrue\else\gpnumanualbibfalse\fi
\newif\ifblind
\ifgpnu@opt@blind\blindtrue\else\blindfalse\fi
\newif\ifgpnu@design
\newif\ifgpnubody

\RequirePackage{etoolbox}

% 校验 type 选项（thesis / design）
\ifdefstring{\gpnu@opt@type}{thesis}{%
  \gpnu@designfalse
}{%
  \ifdefstring{\gpnu@opt@type}{design}{%
    \gpnu@designtrue
  }{%
    \ClassError{gpnu-thesis}{Invalid type '\gpnu@opt@type'}{Use type=thesis (本科毕业论文) or type=design (本科毕业设计).}%
  }%
}
\newcommand\gpnu@doclabel{\ifgpnu@design 本科毕业设计\else 本科毕业论文\fi}

% 解析年份对应的规范文件（支持后续新增 specs/gpnu-spec-<year>.def 自动识别）
\newcommand\gpnu@year{\gpnu@opt@year}
\IfFileExists{specs/gpnu-spec-\gpnu@opt@year.def}{%
  \edef\gpnu@specfile{specs/gpnu-spec-\gpnu@opt@year.def}%
  \edef\gpnu@specyear{\gpnu@opt@year}%
}{%
  \ifdefstring{\gpnu@opt@year}{2024}{%
    \def\gpnu@specfile{specs/gpnu-spec-2026.def}%
    \def\gpnu@specyear{2026}%
    \ClassInfo{gpnu-thesis}{Year 2024 uses 2019 manual specification (specs/gpnu-spec-2026.def)}%
  }{%
    \ifdefstring{\gpnu@opt@year}{2025}{%
      \def\gpnu@specfile{specs/gpnu-spec-2026.def}%
      \def\gpnu@specyear{2026}%
      \ClassInfo{gpnu-thesis}{Year 2025 uses 2019 manual specification (specs/gpnu-spec-2026.def)}%
    }{%
      \ClassError{gpnu-thesis}{Unsupported year '\gpnu@opt@year'}{%
        Available specs: year=2027 (2026 edition), year=2026 (also 2025/2024, 2019 manual). Add specs/gpnu-spec-<year>.def to support a new year.}%
    }%
  }%
}

\LoadClass[UTF8,a4paper,twoside,openany,zihao=-4,fontset=none,linespread=1]{ctexbook}
\RequirePackage{fontspec}

\ifgpnudraftfonts
  \setCJKmainfont{FandolSong-Regular.otf}[Script=,BoldFont=FandolSong-Bold.otf,ItalicFont=FandolKai-Regular.otf]
  \setCJKsansfont{FandolHei-Regular.otf}[Script=,BoldFont=FandolHei-Bold.otf]
  \setCJKmonofont{FandolSong-Regular.otf}[Script=,BoldFont=FandolSong-Bold.otf]
  \setCJKfamilyfont{zhsong}{FandolSong-Regular.otf}[Script=,BoldFont=FandolSong-Bold.otf]
  \setCJKfamilyfont{zhhei}{FandolHei-Regular.otf}[Script=,BoldFont=FandolHei-Bold.otf]
  \newfontfamily\gpnu@circledfont{FandolSong-Regular.otf}
  \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf]
  \ClassWarningNoLine{gpnu-thesis}{DRAFT FONTS: not the required SimSun/SimHei/Times New Roman}
\else
  \IfFontExistsTF{SimSun}{}{\ClassError{gpnu-thesis}{Required font SimSun not found}{Install licensed SimSun and SimHei; or use draftfonts for draft only.}}
  \IfFontExistsTF{SimHei}{}{\ClassError{gpnu-thesis}{Required font SimHei not found}{Install licensed SimHei and SimSun; or use draftfonts for draft only.}}
  \IfFontExistsTF{Times New Roman}{}{\ClassError{gpnu-thesis}{Required font Times New Roman not found}{Install licensed Times New Roman; or use draftfonts for draft only.}}
  \setCJKmainfont{SimSun}[AutoFakeBold=2.5]
  \setCJKsansfont{SimHei}[AutoFakeBold=2.5]
  \setCJKmonofont{SimSun}[AutoFakeBold=2.5]
  \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=2.5]
  \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=2.5]
  \newfontfamily\gpnu@circledfont{SimSun}
  \setmainfont{Times New Roman}
\fi
\providecommand\songti{\CJKfamily{zhsong}}
\providecommand\heiti{\CJKfamily{zhhei}}

% 基础宏包
\RequirePackage{geometry}
\RequirePackage{setspace}
\setstretch{1.5}
\raggedbottom
\RequirePackage{graphicx,amsmath,amssymb,booktabs,array,longtable}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{xcolor}
\RequirePackage{listings}
\RequirePackage{float}
\RequirePackage{algpseudocode}
\RequirePackage{enumitem}
\RequirePackage[perpage,bottom]{footmisc}
\RequirePackage{fancyhdr}
\ifgpnumanualbib\else
  % 默认使用 BibTeX + gbt7714 v3.1.2（须在 hyperref 之前加载以支持引用跳转）
  \RequirePackage[sort,compress,mincompress=3,bibpunct=half,convertpunct=false]{gbt7714}
\fi
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\urlstyle{same}
\def\UrlBreaks{\do\/\do-\do.\do:\do_\do?\do&\do=}
\RequirePackage{bookmark}
\RequirePackage{keyval}

% 通用图表与脚注基础设置（具体线宽、附录编号等可由各年份 spec 覆盖）
\DeclareCaptionFont{gpnusong}{\songti\zihao{5}}
\DeclareCaptionFont{gpnuhei}{\heiti\bfseries\zihao{5}}
\DeclareCaptionLabelFormat{gpnu}{\begingroup\xeCJKsetup{CJKecglue={}}#1#2\endgroup}
\DeclareCaptionLabelSeparator{gpnuspace}{\hspace{0.6\ccwd}}
\captionsetup{labelformat=gpnu,labelsep=gpnuspace,justification=centering,singlelinecheck=false}
\captionsetup[figure]{font=gpnusong,position=bottom}
\captionsetup[subfigure]{font=gpnusong,labelformat=simple,labelsep=space}
\renewcommand\thesubfigure{(\alph{subfigure})}
\captionsetup[table]{font=gpnuhei,position=top,aboveskip=23.4bp,belowskip=6bp}
\AtBeginEnvironment{tabular}{\ifgpnubody\zihao{5}\songti\fi}
\AtBeginEnvironment{longtable}{\zihao{5}\songti}

% 理工高频组件：算法伪代码（三线横线样式，按章编号“算法X.X”）与代码清单（黑白打印友好，按章编号“代码X.X”）
\floatstyle{ruled}
\newfloat{algorithm}{htbp}{loa}[chapter]
\floatname{algorithm}{算法}
\renewcommand\thealgorithm{\arabic{chapter}.\arabic{algorithm}}
\captionsetup[algorithm]{font=gpnuhei,labelformat=gpnu,labelsep=gpnuspace}
\AtBeginEnvironment{algorithmic}{\zihao{5}\songti\setstretch{1.25}}
\algrenewcommand\algorithmicrequire{\textbf{输入：}}
\algrenewcommand\algorithmicensure{\textbf{输出：}}

\renewcommand\lstlistingname{代码}
\captionsetup[lstlisting]{font=gpnuhei,labelformat=gpnu,labelsep=gpnuspace,aboveskip=10bp,belowskip=4bp}
\lstdefinestyle{gpnucode}{
  basicstyle=\ttfamily\zihao{-5}\setstretch{1.15},
  numbers=left,
  numberstyle=\scriptsize\color{black!55},
  numbersep=8pt,
  xleftmargin=2em,
  framexleftmargin=2em,
  frame=tb,
  framerule=0.8pt,
  rulecolor=\color{black!75},
  aboveskip=10bp,
  belowskip=10bp,
  breaklines=true,
  breakatwhitespace=false,
  columns=flexible,
  keepspaces=true,
  showstringspaces=false,
  tabsize=4,
  captionpos=t,
  keywordstyle=\bfseries,
  commentstyle=\color{black!55},
  stringstyle=\color{black!80}
}
\lstnewenvironment{thesiscode}[1][]{\lstset{style=gpnucode,#1}}{}

% 页下注带圈阿拉伯数字：1-10 优先使用宋体原生 Unicode ①–⑩（可检索复制），缺字或超 10 自动回退 \textcircled
\DeclareRobustCommand\gpnu@circlednum[1]{%
  \begingroup\gpnu@circledfont
  \ifnum#1>0\relax\ifnum#1<11\relax
    \iffontchar\font\numexpr"245F+#1\relax
      \char\numexpr"245F+#1\relax
    \else
      \fontencoding{OT1}\fontfamily{cmr}\selectfont\textcircled{\number#1}%
    \fi
  \else
    \fontencoding{OT1}\fontfamily{cmr}\selectfont\textcircled{\number#1}%
  \fi\else
    \fontencoding{OT1}\fontfamily{cmr}\selectfont\textcircled{\number#1}%
  \fi
  \endgroup
}
\renewcommand\thefootnote{\gpnu@circlednum{\arabic{footnote}}}
\renewcommand\footnotelayout{\songti\zihao{-5}\setstretch{1}}
\long\def\@makefntext#1{\parindent 1em\noindent\hb@xt@1.8em{\hss\@makefnmark\hspace{0.25em}}#1}
\interfootnotelinepenalty=10000

\renewcommand\thefigure{\arabic{chapter}.\arabic{figure}}
\renewcommand\thetable{\arabic{chapter}.\arabic{table}}
\renewcommand\theequation{\arabic{chapter}.\arabic{equation}}

% 论文元数据接口
\newcommand\gpnu@title{请填写中文论文题目}
\newcommand\gpnu@titleen{Please Enter the English Title}
\newcommand\gpnu@college{请填写学院全称}
\newcommand\gpnu@major{请填写专业名称}
\newcommand\gpnu@author{请填写姓名}
\newcommand\gpnu@id{请填写学号}
\newcommand\gpnu@supervisor{请填写指导教师}
\newcommand\gpnu@supervisorext{}
\newcommand\gpnu@date{2027年5月}
\newcommand\gpnu@shorttitle{}
\newcommand\gpnu@secretlevel{}

\newcommand\thesissetup[1]{\setkeys{gpnu}{#1}}
\define@key{gpnu}{title}{\renewcommand\gpnu@title{#1}}
\define@key{gpnu}{title-en}{\renewcommand\gpnu@titleen{#1}}
\define@key{gpnu}{college}{\renewcommand\gpnu@college{#1}}
\define@key{gpnu}{major}{\renewcommand\gpnu@major{#1}}
\define@key{gpnu}{author}{\renewcommand\gpnu@author{#1}}
\define@key{gpnu}{student-id}{\renewcommand\gpnu@id{#1}}
\define@key{gpnu}{supervisor}{\renewcommand\gpnu@supervisor{#1}}
\define@key{gpnu}{supervisor-ext}{\renewcommand\gpnu@supervisorext{#1}}
\define@key{gpnu}{date}{\renewcommand\gpnu@date{#1}}
\define@key{gpnu}{header-title}{\renewcommand\gpnu@shorttitle{#1}}
\define@key{gpnu}{secret-level}{\renewcommand\gpnu@secretlevel{#1}}

% 双导师组合（第一指导教师与第二指导教师以顿号隔开）
\newcommand\gpnu@fullsupervisor{%
  \ifdefempty{\gpnu@supervisorext}{\gpnu@supervisor}{\gpnu@supervisor、\gpnu@supervisorext}%
}

% 盲审信息脱敏助手：\blindhide[替代内容]{原始内容}
\newcommand\blindhide[2][]{\ifgpnublind #1\else #2\fi}
\newcommand\gpnu@maybeblind[1]{\ifgpnublind\else #1\fi}

% 通用标题与结构命令
\newcommand\gpnu@centerheading[1]{\par\vspace*{23.4bp}{\centering\heiti\bfseries\zihao{3}#1\par}\vspace{23.4bp}}
\newcommand\thesisunnumberedchapter[1]{\clearpage\phantomsection\addcontentsline{toc}{chapter}{#1}\gpnu@centerheading{#1}\@afterindenttrue\@afterheading}
\newcommand\thesisdeclaration{\input{frontmatter/declaration}}
\newcommand\thesisdefaultdeclaration{\gpnu@renderdeclaration}
\newcommand\gpnu@bibstyle{gbt7714-2025-numeric}
\ifgpnumanualbib
  \newcommand\thesisreferences[1][backmatter/references]{\thesisunnumberedchapter{参考文献}\input{#1}}
\else
  \renewcommand\bibsection{\thesisunnumberedchapter{参考文献}}
  \setlength\bibsep{0pt}
  \renewcommand\bibfont{\songti\zihao{-4}\xeCJKsetup{CJKecglue={}}\hbadness=10000}
  \newcommand\thesisreferences[1][backmatter/references]{%
    \bibliographystyle{\gpnu@bibstyle}%
    \bibliography{#1}%
  }
\fi
\newcommand\thesismanualreferences[1][backmatter/references]{\thesisunnumberedchapter{参考文献}\input{#1}}
\newcommand\thesisacknowledgements[1]{%
  \ifgpnublind
    % 校级抽检盲审要求：致谢环节不出现在评审论文中
  \else
    \thesisunnumberedchapter{致谢}\input{#1}%
  \fi
}
\newcommand\thesisappendix[1]{\clearpage\chapter{#1}}

% 顺序编码制参考文献基础命令（默认走 BibTeX + gbt7714，manualbib 模式走零依赖手工列表）
% 局部关闭 xeCJK 自动中英间距，避免 [J]/[M]/[S]/[EB/OL] 及半角括号前出现多余空隙
\newcounter{gpnubib}
\newenvironment{thesisbibliography}{%
  \par\setcounter{gpnubib}{0}\songti\zihao{-4}\setlength\parskip{0pt}%
  \xeCJKsetup{CJKecglue={}}\sloppy
}{\par}
\newif\ifgpnu@citefirst
\newcommand\gpnu@citeitem[1]{%
  \ifgpnu@citefirst\gpnu@citefirstfalse\else,\fi
  \ref{bib:#1}%
}
\ifgpnumanualbib
  % 手工模式：支持单篇 \cite{k1} / \thesiscite{k1}、多篇与带页码引用
  \newcommand\thesiscite[2][]{%
    \textsuperscript{[\gpnu@citefirsttrue\forcsvlist{\gpnu@citeitem}{#2}]#1}%
  }
  \newcommand\thesisciterange[2]{%
    \textsuperscript{[\ref{bib:#1}-\ref{bib:#2}]}%
  }
  \renewcommand\cite{\thesiscite}
\else
  % BibTeX 默认模式：\cite 原生支持排序、压缩 [1-3] 与页码 \cite[15]{k1}，同时兼容 \thesiscite
  \newcommand\thesiscite[2][]{\ifstrempty{#1}{\cite{#2}}{\cite[#1]{#2}}}
  \newcommand\thesisciterange[2]{\cite{#1,#2}}
\fi

% 第四层标题文字与图表注辅助命令
\newcommand\fourthheading[1]{{\heiti\bfseries\zihao{-4}#1}\par\ifdim\leftmargin=0pt\hspace*{2\ccwd}\fi\ignorespaces}
\newcommand\tablenote[1]{\par\smallskip{\raggedright\songti\zihao{-5}注：#1\par}}
\newcommand\figurenote[1]{\par{\centering\songti\zihao{-5}#1\par}}

% 跨页三线长表环境：\begin{thesislongtable}{列格式}{表题}{标签}{表头行} ... \end{thesislongtable}
% 首页显示“表X.X 表题”，续页自动重复表头并居中标注“续表X.X”（五号黑体加粗）
\newenvironment{thesislongtable}[4]{%
  \begingroup
  \zihao{5}\songti
  \setlength\LTcapwidth{\textwidth}%
  \begin{longtable}{#1}%
    \caption{#2}\label{#3}\\
    \toprule #4 \\ \midrule
    \endfirsthead
    \multicolumn{\LT@cols}{c}{\heiti\bfseries\zihao{5}\begingroup\xeCJKsetup{CJKecglue={}}续表\thetable\endgroup}\\[6bp]
    \toprule #4 \\ \midrule
    \endhead
    \bottomrule
    \endfoot
    \bottomrule
    \endlastfoot
}{%
  \end{longtable}%
  \endgroup
}

% 加载对应年份的规范定义文件
\input{\gpnu@specfile}

\AtBeginDocument{%
  \renewcommand\thelstlisting{\arabic{chapter}.\arabic{lstlisting}}%
  \ifgpnublind
    \hypersetup{pdftitle={\gpnu@title},pdfauthor={}}%
  \else
    \hypersetup{pdftitle={\gpnu@title},pdfauthor={\gpnu@author}}%
  \fi
  \setlength\parindent{2\ccwd}%
}
\endinput
