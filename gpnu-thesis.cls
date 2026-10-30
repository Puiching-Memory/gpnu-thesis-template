% 广东技术师范大学本科毕业设计（论文）模板
% 依据用户提供的《毕业设计（论文）手册》格式规范，不是学校官方模板。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{gpnu-thesis}[2026/10/29 v1.0 GPNU undergraduate thesis]
\newif\ifgpnuarts
\newif\ifgpnudraftfonts
\newif\ifgpnubody
\DeclareOption{arts}{\gpnuartstrue}
\DeclareOption{stem}{\gpnuartsfalse}
\DeclareOption{draftfonts}{\gpnudraftfontstrue}
\DeclareOption*{\ClassError{gpnu-thesis}{Unknown option \CurrentOption}{Use stem, arts, or draftfonts.}}
\ProcessOptions\relax
\LoadClass[UTF8,a4paper,twoside,openany,zihao=-4,fontset=none,linespread=1]{ctexbook}
\RequirePackage{fontspec}
\ifgpnudraftfonts
  \setCJKmainfont{FandolSong-Regular.otf}[Script=Default,BoldFont=FandolSong-Bold.otf,ItalicFont=FandolKai-Regular.otf]
  \setCJKsansfont{FandolHei-Regular.otf}[Script=Default,BoldFont=FandolHei-Bold.otf]
  \setCJKmonofont{FandolSong-Regular.otf}[Script=Default]
  \setCJKfamilyfont{zhsong}{FandolSong-Regular.otf}[Script=Default]
  \setCJKfamilyfont{zhhei}{FandolHei-Regular.otf}[Script=Default,BoldFont=FandolHei-Bold.otf]
  \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf]
  \ClassWarningNoLine{gpnu-thesis}{DRAFT FONTS: not the required SimSun/SimHei/Times New Roman}
\else
  \IfFontExistsTF{SimSun}{}{\ClassError{gpnu-thesis}{Required font SimSun not found}{Install licensed SimSun and SimHei; or use draftfonts for draft only.}}
  \IfFontExistsTF{SimHei}{}{\ClassError{gpnu-thesis}{Required font SimHei not found}{Install licensed SimHei; or use draftfonts for draft only.}}
  \IfFontExistsTF{Times New Roman}{}{\ClassError{gpnu-thesis}{Required font Times New Roman not found}{Install licensed Times New Roman; or use draftfonts for draft only.}}
  \setCJKmainfont{SimSun}[AutoFakeBold=2.5]
  \setCJKsansfont{SimHei}[AutoFakeBold=2.5]
  \setCJKmonofont{SimSun}
  \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=2.5]
  \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=2.5]
  \setmainfont{Times New Roman}
\fi
\providecommand\songti{\CJKfamily{zhsong}}
\providecommand\heiti{\CJKfamily{zhhei}}
\RequirePackage[inner=3cm,outer=2cm,top=2.8cm,bottom=2.2cm,
  headheight=15bp,headsep=13.45bp,footskip=22.76bp,bindingoffset=0cm]{geometry}
% 页眉区域上缘距顶约 1.8cm；页脚基线距底 1.4cm。
\RequirePackage{setspace}
\setstretch{1.5}
\raggedbottom
\RequirePackage{etoolbox,graphicx,amsmath,amssymb,booktabs,array,longtable}
\RequirePackage{caption}
\DeclareCaptionFont{gpnusong}{\songti\zihao{5}}
\DeclareCaptionFont{gpnuhei}{\heiti\bfseries\zihao{5}}
\captionsetup{labelsep=space,justification=centering,singlelinecheck=false}
\captionsetup[figure]{font=gpnusong,position=bottom}
\captionsetup[table]{font=gpnuhei,position=top,aboveskip=23.4bp,belowskip=6bp}
\AtBeginEnvironment{tabular}{\ifgpnubody\zihao{5}\songti\fi}
\AtBeginEnvironment{longtable}{\zihao{5}\songti}
\RequirePackage{enumitem}
\RequirePackage[perpage,bottom]{footmisc}
\renewcommand\thefootnote{\begingroup\fontencoding{OT1}\fontfamily{cmr}\selectfont\textcircled{\arabic{footnote}}\endgroup}
\renewcommand\footnotelayout{\songti\zihao{-5}\setstretch{1}}
\interfootnotelinepenalty=10000
\RequirePackage{fancyhdr}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\RequirePackage{bookmark}
\newcommand\gpnu@title{请填写中文论文题目}
\newcommand\gpnu@titleen{Please Enter the English Title}
\newcommand\gpnu@college{电子与信息学院}
\newcommand\gpnu@major{请填写专业}
\newcommand\gpnu@author{请填写姓名}
\newcommand\gpnu@id{请填写学号}
\newcommand\gpnu@supervisor{请填写指导教师}
\newcommand\gpnu@date{请填写日期}
\newcommand\gpnu@shorttitle{}
\newcommand\thesissetup[1]{\setkeys{gpnu}{#1}}
\RequirePackage{keyval}
\define@key{gpnu}{title}{\renewcommand\gpnu@title{#1}}
\define@key{gpnu}{title-en}{\renewcommand\gpnu@titleen{#1}}
\define@key{gpnu}{college}{\renewcommand\gpnu@college{#1}}
\define@key{gpnu}{major}{\renewcommand\gpnu@major{#1}}
\define@key{gpnu}{author}{\renewcommand\gpnu@author{#1}}
\define@key{gpnu}{student-id}{\renewcommand\gpnu@id{#1}}
\define@key{gpnu}{supervisor}{\renewcommand\gpnu@supervisor{#1}}
\define@key{gpnu}{date}{\renewcommand\gpnu@date{#1}}
\define@key{gpnu}{header-title}{\renewcommand\gpnu@shorttitle{#1}}
\fancypagestyle{thesis}{%
  \fancyhf{}
  \fancyhead[CO]{\songti\zihao{5}\ifdefempty{\gpnu@shorttitle}{\gpnu@title}{\gpnu@shorttitle}}
  \fancyhead[CE]{\songti\zihao{5}广东技术师范大学本科毕业设计（论文）}
  \fancyfoot[C]{\zihao{5}\thepage}
  \renewcommand\headrulewidth{0pt}
}
\fancypagestyle{plain}{\fancyhf{}\fancyhead[CO]{\songti\zihao{5}\ifdefempty{\gpnu@shorttitle}{\gpnu@title}{\gpnu@shorttitle}}\fancyhead[CE]{\songti\zihao{5}广东技术师范大学本科毕业设计（论文）}\fancyfoot[C]{\zihao{5}\thepage}\renewcommand\headrulewidth{0pt}}
\ctexset{
  chapter={name={,},number=\arabic{chapter},format=\raggedright\heiti\bfseries\zihao{3},
    beforeskip=23.4bp,afterskip=23.4bp,aftername=\quad,fixskip=true},
  section={format=\raggedright\heiti\bfseries\zihao{-3},beforeskip=11.7bp,afterskip=11.7bp,aftername=\quad},
  subsection={format=\raggedright\heiti\bfseries\zihao{4},beforeskip=11.7bp,afterskip=11.7bp,aftername=\quad}
}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\ifgpnuarts
  \ctexset{chapter={number=\chinese{chapter},aftername=、,format=\centering\heiti\bfseries\zihao{3}},
    section={number=（\chinese{section}）,aftername=\quad},subsection={number=\arabic{subsection},aftername=\quad}}
  % 文科换章不强制换页；参考文献、致谢及附录仍另起一页。
  \renewcommand\chapter{\par\addpenalty{-\@highpenalty}\vspace{23.4bp}%
    \thispagestyle{plain}\global\@topnum\z@\@afterindenttrue\secdef\@chapter\@schapter}
\fi
\renewcommand\thefigure{\arabic{chapter}.\arabic{figure}}
\renewcommand\thetable{\arabic{chapter}.\arabic{table}}
\renewcommand\theequation{\arabic{chapter}.\arabic{equation}}
\newcommand\thesisfrontmatter{\pagestyle{empty}\pagenumbering{gobble}\hypersetup{pageanchor=false}}
\newcommand\thesismainmatter{\cleardoublepage\gpnubodytrue\pagenumbering{arabic}\pagestyle{thesis}\hypersetup{pageanchor=true}\setlength\parindent{2\ccwd}}
\newcommand\gpnu@coverfield[1]{\underline{\makebox[78mm][c]{#1}}}
\newcommand\gpnu@centerheading[1]{\par\vspace*{23.4bp}{\centering\heiti\bfseries\zihao{3}#1\par}\vspace{23.4bp}}
\newcommand\thesisunnumberedchapter[1]{\clearpage\phantomsection\addcontentsline{toc}{chapter}{#1}\gpnu@centerheading{#1}\@afterindenttrue\@afterheading}
\newcommand\thesiscover{%
  \begingroup\setstretch{1}
  \thispagestyle{empty}
  \vspace*{8mm}
  \begin{center}
    \includegraphics[width=\textwidth]{assets/university-name.png}\par
    \vspace{18mm}
    {\heiti\bfseries\zihao{1}毕 业 设 计（论 文）\par}
    \vspace{20mm}
    {\zihao{3}\renewcommand\arraystretch{1.5}%
    \begin{tabular}{@{}p{21mm}p{128mm}@{}}
      题\quad 目：&\gpnu@title\\
      （英文）：&\gpnu@titleen
    \end{tabular}\par}
    \vspace{16mm}
    {\zihao{4}\renewcommand\arraystretch{1.75}%
    \begin{tabular}{rl}
      院\quad\quad 别：&\gpnu@coverfield{\gpnu@college}\\
      专\quad\quad 业：&\gpnu@coverfield{\gpnu@major}\\
      姓\quad\quad 名：&\gpnu@coverfield{\gpnu@author}\\
      学\quad\quad 号：&\gpnu@coverfield{\gpnu@id}\\
      指导教师：&\gpnu@coverfield{\gpnu@supervisor}\\
      日\quad\quad 期：&\gpnu@coverfield{\gpnu@date}
    \end{tabular}}
  \end{center}\clearpage\endgroup
}
\newcommand\thesisdeclaration{\input{frontmatter/declaration}}
\newenvironment{cnabstract}{\clearpage
  \vspace*{23.4bp}{\centering\heiti\bfseries\zihao{2}\gpnu@title\par}\vspace{23.4bp}
  \gpnu@centerheading{摘要}\songti\zihao{-4}\setlength\parindent{2\ccwd}}{\par\clearpage}
\newenvironment{enabstract}{\clearpage
  \vspace*{23.4bp}{\centering\bfseries\zihao{2}\gpnu@titleen\par}\vspace{23.4bp}
  \vspace{23.4bp}{\centering\bfseries\zihao{3}ABSTRACT\par}\vspace{23.4bp}
  \zihao{-4}\setlength\parindent{2\ccwd}}{\par\clearpage}
\newcommand\cnkeywords[1]{\par\vspace{\baselineskip}\noindent\hspace*{2\ccwd}{\heiti\bfseries\zihao{4}关键词：}#1\par}
\newcommand\enkeywords[1]{\par\vspace{\baselineskip}\noindent\hspace*{2\ccwd}{\bfseries\zihao{4}Key words: }#1\par}
\renewcommand\tableofcontents{\clearpage\pdfbookmark[0]{目录}{toc}\gpnu@centerheading{目录}\@starttoc{toc}\clearpage}
\renewcommand*\l@chapter[2]{\vskip 4bp\begingroup\heiti\zihao{-4}\@dottedtocline{0}{0em}{2.5em}{#1}{#2}\endgroup}
\renewcommand*\l@section{\@dottedtocline{1}{2em}{3em}}
\renewcommand*\l@subsection{\@dottedtocline{2}{4em}{4em}}
\newcommand\thesisreferences{\thesisunnumberedchapter{参考文献}\input{backmatter/references}}
% 手册明确采用 GB/T 7714-2005，因此使用可直接编辑的著录列表。
\newcounter{gpnubib}
\newenvironment{thesisbibliography}{\par\setcounter{gpnubib}{0}\songti\zihao{-4}\setlength\parskip{0pt}}{\par}
\newcommand\thesiscite[1]{\textsuperscript{[\ref{bib:#1}]}}
\newcommand\thesisbibitem[1]{\par\refstepcounter{gpnubib}\label{bib:#1}\noindent\hangindent=2em\hangafter=1\mbox{[\arabic{gpnubib}]}\ignorespaces}
\newcommand\thesisappendices{\clearpage\appendix
  \ctexset{chapter={name={附录,},number=\Alph{chapter},format=\centering\heiti\bfseries\zihao{3},aftername=\quad}}
  \renewcommand\thefigure{\Alph{chapter}\arabic{figure}}
  \renewcommand\thetable{\Alph{chapter}\arabic{table}}
  \renewcommand\theequation{\Alph{chapter}\arabic{equation}}}
\newcommand\thesisappendix[1]{\clearpage\chapter{#1}}
\ifgpnuarts
  \newenvironment{fourthlevel}{\begin{enumerate}[label=（\arabic*）,leftmargin=2\ccwd,labelsep=0pt,font=\heiti\bfseries,itemsep=0pt,parsep=0pt]}{\end{enumerate}}
  \newenvironment{fifthlevel}{\begin{enumerate}[label=\arabic*）,leftmargin=2\ccwd,labelsep=0pt,itemsep=0pt,parsep=0pt]}{\end{enumerate}}
\else
  \newenvironment{fourthlevel}{\begin{enumerate}[label=\arabic*、,leftmargin=2\ccwd,labelsep=0pt,font=\heiti\bfseries,itemsep=0pt,parsep=0pt]}{\end{enumerate}}
  \newenvironment{fifthlevel}{\begin{enumerate}[label=（\arabic*）,leftmargin=2\ccwd,labelsep=0pt,itemsep=0pt,parsep=0pt]}{\end{enumerate}}
\fi
\newcommand\fourthheading[1]{{\heiti\bfseries\zihao{-4}#1}\par}
\newcommand\tablenote[1]{\par\smallskip{\raggedright\songti\zihao{-5}注：#1\par}}
\newcommand\figurenote[1]{\par{\centering\songti\zihao{-5}#1\par}}
\AtBeginDocument{\hypersetup{pdftitle={\gpnu@title},pdfauthor={\gpnu@author}}\setlength\parindent{2\ccwd}}
\endinput
