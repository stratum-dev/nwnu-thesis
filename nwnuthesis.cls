%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  nwnuthesis.cls
%  西北师范大学硕士学位论文 —— 文档类
%
%  本文件集中收纳论文的：
%    - 文档类选项与 book 基类
%    - 宏包加载与页面参数
%    - 中文字体族与字号命令
%    - 章、节标题，目录，图表题注格式
%    - 定理、引理等数学环境
%    - 页眉页脚与 matter 命令
%    - 封面、原创性声明、授权书版式
%    - 参考文献版式与引用命令
%
%  正文内容统一写在 main.tex 中，本文件不含任何论文正文。
%  编译方式：XeLaTeX
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\NeedsTeXFormat{LaTeX2e}[1995/12/01]
\ProvidesClass{nwnuthesis}[2026/12/06 v1.0 NWNU master thesis class]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax
\LoadClass[a4paper,12pt,openany,twoside]{book}

%===========================================================================
% 1. 宏包加载
%===========================================================================
\RequirePackage{enumerate}
\RequirePackage[chapter]{algorithm}
\RequirePackage{algorithmic}
\RequirePackage{graphicx}                   % 支持 PDF/PNG/JPG
\RequirePackage{adjustbox}                  % 表格超宽时自动缩放
\RequirePackage{geometry}
\geometry{left=3.0cm,right=3.0cm,top=3.0cm,bottom=3.0cm}
\RequirePackage{titlesec}                   % 章节标题格式
\RequirePackage{titletoc}                   % 目录格式
\RequirePackage{fancyhdr}                   % 页眉页脚
\RequirePackage{iftex}
\ifPDFTeX
  \RequirePackage[fontset=windows]{ctex}    % pdfLaTeX：Windows 系统字体
\else
  \RequirePackage[fontset=none]{ctex}       % XeLaTeX：字体由 assets/fonts 提供
\fi
\RequirePackage{color}                      % 颜色
\RequirePackage{amsmath}                    % 数学公式
\RequirePackage{amsthm}                     % 定理环境
\RequirePackage{amssymb}                    % 数学符号
\RequirePackage[below]{placeins}            % 浮动体不跨 section
\RequirePackage{flafter}                    % 浮动体不出现在引用之前
\RequirePackage{multirow}                   % 表格合并行
\RequirePackage{booktabs}                   % 三线表
\RequirePackage{longtable}                  % 跨页表格
\RequirePackage{tabularx}                   % 自动列宽
\RequirePackage{setspace}                   % 行距
\RequirePackage{subfigure}                  % 子图
\RequirePackage[subfigure]{ccaption}        % 子图中文标题
\RequirePackage[sort&compress,numbers]{natbib}
\RequirePackage{enumitem}                   % 列表格式
\RequirePackage{calc}                       % 长度运算
\RequirePackage{etoolbox}                   % 环境钩子
% 拉丁正文：pdfLaTeX 用 newtxtext，XeLaTeX 用 TeX Gyre Termes
\ifPDFTeX
  \RequirePackage[T1]{fontenc}
  \RequirePackage{newtxtext}
\else
  \RequirePackage{fontspec}
  \setmainfont[Path=assets/fonts/,
    BoldFont=timesbd.ttf,
    ItalicFont=timesi.ttf,
    BoldItalicFont=timesbi.ttf]{times.ttf}
\fi
% newtxmath 与 amsthm 都定义 \openbox，先解除再让 newtxmath 提供 QED 方块
\let\openbox\relax
\RequirePackage{newtxmath}                  % Times 风格数学字体
\RequirePackage{bm}                         % 数学黑斜体
\RequirePackage{indentfirst}                % 首段缩进
\RequirePackage{lastpage}
\RequirePackage{layout}
\RequirePackage[titles,subfigure]{tocloft}
\RequirePackage{caption}
\RequirePackage{ragged2e}
\RequirePackage{url}
\RequirePackage[unicode,
  pdfstartview=FitH,
  bookmarksnumbered=true,
  bookmarksopen=true,
  colorlinks=false,
  pdfborder={0 0 1},
  citecolor=black,
  linkcolor=black,
  anchorcolor=black,
  urlcolor=black,
  breaklinks=true
]{hyperref}

% 书签中的 \quad 用空格代替，避免 PDF 字符串警告
\pdfstringdefDisableCommands{\def\quad{ }}

% 图片默认在 figures/ 子目录下查找
\graphicspath{{figures/}}

% 算法题注字号
\DeclareCaptionFont{myfont}{\fontsize{10.5pt}{10.5pt}\selectfont}
\captionsetup[algorithm]{font=myfont}

% 公式编号：章-序号；引用括号用全角
\renewcommand{\theequation}{\thechapter-\arabic{equation}}
\def\tagform@#1{\maketag@@@{（\ignorespaces#1\unskip）}}

%===========================================================================
% 2. 中文字体族与字号
%===========================================================================
% 中文字体族：pdfLaTeX 使用 fontset=windows；XeLaTeX 使用 assets/fonts 本机字体
\ifPDFTeX
  % ctex fontset=windows 已定义 song/hei/kai/fs/li
\else
  \setCJKmainfont[Path=assets/fonts/,FontIndex=0,AutoFakeBold=2.5]{simsun.ttc}
  \setCJKsansfont[Path=assets/fonts/,AutoFakeBold=2.5]{simhei.ttf}
  \setCJKmonofont[Path=assets/fonts/]{simfang.ttf}
  \setCJKfamilyfont{song}[Path=assets/fonts/,FontIndex=0,AutoFakeBold=2.5]{simsun.ttc}
  \setCJKfamilyfont{hei}[Path=assets/fonts/,AutoFakeBold=2.5]{simhei.ttf}
  \setCJKfamilyfont{kai}[Path=assets/fonts/,AutoFakeBold=2.5]{simkai.ttf}
  \setCJKfamilyfont{fs}[Path=assets/fonts/,AutoFakeBold=2.5]{simfang.ttf}
  \setCJKfamilyfont{li}[Path=assets/fonts/,AutoFakeBold=2.5]{simli.ttf}
  % 补齐 ctex 在 fontset=none 下未定义的字体命令
  \providecommand{\songti}{\CJKfamily{song}}
  \providecommand{\heiti}{\CJKfamily{hei}}
  \providecommand{\kaishu}{\CJKfamily{kai}}
  \providecommand{\fangsong}{\CJKfamily{fs}}
  \providecommand{\lishu}{\CJKfamily{li}}
\fi

\newcommand{\SongFont}{\CJKfamily{song}}    % 宋体
\newcommand{\FangSongFont}{\CJKfamily{fs}}  % 仿宋体
\newcommand{\KaiFont}{\CJKfamily{kai}}      % 楷体
\newcommand{\HeiFont}{\CJKfamily{hei}}      % 黑体
\newcommand{\LiSuFont}{\CJKfamily{li}}      % 隶书

\newcommand{\FontSizeOne}{\fontsize{26pt}{26pt}\selectfont}       % 一号
\newcommand{\FontSizeSmallOne}{\fontsize{24pt}{24pt}\selectfont}      % 小一
\newcommand{\FontSizeTwo}{\fontsize{22pt}{22pt}\selectfont}       % 二号
\newcommand{\FontSizeTwenty}{\fontsize{20pt}{20pt}\selectfont}          % 20pt
\newcommand{\FontSizeSmallTwo}{\fontsize{18pt}{18pt}\selectfont}      % 小二
\newcommand{\FontSizeThree}{\fontsize{16pt}{16pt}\selectfont}      % 三号
\newcommand{\FontSizeSmallThree}{\fontsize{15pt}{15pt}\selectfont}     % 小三
\newcommand{\FontSizeFour}{\fontsize{14pt}{14pt}\selectfont}       % 四号
\newcommand{\FontSizeSmallFour}{\fontsize{12pt}{12pt}\selectfont}      % 小四
\newcommand{\FontSizeFive}{\fontsize{10.5pt}{10.5pt}\selectfont}   % 五号
\newcommand{\FontSizeSmallFive}{\fontsize{9pt}{9pt}\selectfont}        % 小五

%===========================================================================
% 3. 版面与全局排版参数
%===========================================================================
\setlength{\headheight}{24pt}
\setlength{\textheight}{23cm}

\newcommand\chapterPrefix{第}
\newcommand\chapterSuffix{章}

% 罗列环境布局
\setitemize{leftmargin=3em,itemsep=0em,partopsep=0em,parsep=0em,topsep=0em}
\setenumerate{leftmargin=3em,itemsep=0em,partopsep=0em,parsep=0em,topsep=0em}

% 自定义项目列表 \begin{PublicationList} ... \end{PublicationList}
\newcounter{publicationCounter}
\newenvironment{PublicationList}{%
  \begin{list}{[\arabic{publicationCounter}]}{%
      \usecounter{publicationCounter}
      \setlength{\leftmargin}{4em}
      \setlength{\itemindent}{0em}
      \setlength{\labelsep}{1em}
      \setlength{\rightmargin}{0em}
      \setlength{\topsep}{0ex}
      \setlength{\parsep}{0ex}
      \setlength{\itemsep}{0ex}
      \setlength{\listparindent}{0pt}%
  }}{%
  \end{list}}

% 正文字号：小四 12pt，并收紧公式上下间距
\renewcommand\normalsize{%
  \@setfontsize\normalsize{12pt}{12pt}%
  \setlength\abovedisplayskip{4pt}%
  \setlength\abovedisplayshortskip{4pt}%
  \setlength\belowdisplayskip{\abovedisplayskip}%
  \setlength\belowdisplayshortskip{\abovedisplayshortskip}%
  \let\@listi\@listI}

% 默认字体与行距
\def\defaultFont{\renewcommand{\baselinestretch}{1.67}\normalsize\selectfont}
\setlength{\baselineskip}{18pt}

% 全文使用 sloppypar 断行策略（原 \begin{sloppypar}...\end{sloppypar} 收归此处）
\AtBeginDocument{\begin{sloppypar}}
\AtEndDocument{\end{sloppypar}}

% 模板说明性文字（红色提示）
\newcommand{\templateNote}[1]{\textcolor[rgb]{1.00,0.00,0.00}{#1}}

%===========================================================================
% 4. 目录格式
%===========================================================================
\renewcommand{\contentsname}{目\quad 录}
\setcounter{tocdepth}{2}

\titlecontents{chapter}[0em]{\FontSizeSmallFour\HeiFont}%
{\chapterPrefix~~\thecontentslabel~~\chapterSuffix~~~}{}%
{\titlerule*[5pt]{$\cdot$}\FontSizeSmallFour\contentspage}
\titlecontents{appendixchapter}[0em]{\FontSizeSmallFour\HeiFont}%
{附录~~\thecontentslabel~~~}{}%
{\titlerule*[5pt]{$\cdot$}\FontSizeSmallFour\contentspage}
\def\toclevel@appendixchapter{0}
\titlecontents{section}[1em]{\FontSizeSmallFour\SongFont}%
{\thecontentslabel\quad}{}%
{\hspace{.25em}\titlerule*[5pt]{$\cdot$}\FontSizeSmallFour\contentspage}
\titlecontents{subsection}[2em]{\FontSizeSmallFour\SongFont}%
{\thecontentslabel\quad}{}%
{\hspace{.25em}\titlerule*[5pt]{$\cdot$}\FontSizeSmallFour\contentspage}

\renewcommand{\cftdotsep}{1.1}
\renewcommand{\listfigurename}{图片索引}
\setcounter{lofdepth}{1}
\renewcommand{\listtablename}{表格索引}

% 图、表目录（当前论文未使用，保留供扩展）
\newcommand{\listOfFiguresLabel}{图~}
\renewcommand{\numberline}[1]{\SongFont\FontSizeSmallFour\listOfFiguresLabel~#1\hspace*{\baselineskip}}
\newcommand{\listOfTablesLabel}{表~}
\renewcommand{\numberline}[1]{\SongFont\FontSizeSmallFour\listOfTablesLabel~#1\hspace*{\baselineskip}}

%===========================================================================
% 5. 章、节标题格式
%===========================================================================
\setcounter{secnumdepth}{2} % 编号到 subsection，subsubsection 及以下不编号
\setlength{\parindent}{2em}
\renewcommand{\chaptername}{\chapterPrefix\arabic{chapter}\chapterSuffix}

% 正文/附录的章标签与页眉标签
\newcommand{\nwnu@chapterlabel}{\chapterPrefix\arabic{chapter}\chapterSuffix}
\newcommand{\nwnu@chaptermark}{第\thechapter 章}

\titleformat{\chapter}{\centering\FontSizeThree\HeiFont}{\nwnu@chapterlabel}{1em}{}
\titlespacing{\chapter}{0pt}{-10pt}{18pt}
\titleformat{\section}{\FontSizeFour\HeiFont}{\thesection}{1em}{}
\titlespacing{\section}{0pt}{20pt}{8pt}
\titleformat{\subsection}{\FontSizeFour\HeiFont}{\thesubsection}{1em}{}
\titlespacing{\subsection}{0pt}{20pt}{8pt}
% 三级及以下标题（subsubsection / paragraph / subparagraph）：
% 不编号、不编入目录，统一为小四号黑体加粗
\titleformat{\subsubsection}{\FontSizeSmallFour\HeiFont\bfseries}{}{0pt}{}
\titlespacing{\subsubsection}{0pt}{6pt}{6pt}
% 段落小标题：与正文同行，沿用正文首行缩进
\renewcommand\paragraph{\@startsection{paragraph}{4}{\parindent}%
  {3.25ex \@plus1ex \@minus.2ex}%
  {-1em}%
  {\normalfont\FontSizeSmallFour\HeiFont\bfseries}}
% 小段标题：与正文同行，沿用正文首行缩进
\renewcommand\subparagraph{\@startsection{subparagraph}{5}{\parindent}%
  {3.25ex \@plus1ex \@minus.2ex}%
  {-1em}%
  {\normalfont\FontSizeSmallFour\HeiFont\bfseries}}

% 两字章标题自动在中间插入 \quad
\ExplSyntaxOn
\cs_new:Npn \nwnu_twospace:n #1
  {
    \int_compare:nNnTF { \tl_count:n {#1} } = { 2 }
      { \tl_item:nn {#1} {1} \exp_not:N \quad \tl_item:nn {#1} {2} }
      { \exp_not:n {#1} }
  }
\cs_new_eq:NN \nwnu@twospace \nwnu_twospace:n
\ExplSyntaxOff

% 重定义 \@chapter、\@schapter，使页眉获得“第 X 章 标题”
\def\@chapter[#1]#2{%
  \protected@xdef\nwnu@chaptertitle{\nwnu@twospace{#2}}%
  \protected@xdef\nwnu@chaptertoctitle{\nwnu@twospace{#1}}%
  \ifnum \c@secnumdepth >\m@ne
  \if@mainmatter
  \refstepcounter{chapter}%
  \typeout{\@chapapp\space\thechapter.}%
  \phantomsection
  \ifnwnu@appendix
    \addcontentsline{toc}{appendixchapter}%
    {\protect\numberline{\thechapter}\nwnu@chaptertoctitle}%
  \else
    \addcontentsline{toc}{chapter}%
    {\protect\numberline{\thechapter}\nwnu@chaptertoctitle}%
  \fi
  \protected@xdef\leftmark{\nwnu@chaptermark\quad\nwnu@chaptertitle}%
  \else
  \addcontentsline{toc}{chapter}{\nwnu@chaptertoctitle}%
  \fi
  \else
  \addcontentsline{toc}{chapter}{\nwnu@chaptertoctitle}%
  \fi
  \chaptermark{\nwnu@chaptertoctitle}%
  \if@twocolumn
  \@topnewpage[\@makechapterhead{\nwnu@chaptertitle}]%
  \else
  \@makechapterhead{\nwnu@chaptertitle}%
  \@afterheading
\fi}

% 正文 matter 中的无编号章节自动进入目录
% 用法与 \chapter 一致：\chapter*[目录短标题]{章节标题}
\def\@schapter{\@ifnextchar[{\nwnu@schapter}{\nwnu@schapter[]}}
\def\nwnu@schapter[#1]#2{%
  \protected@xdef\nwnu@chaptertitle{\nwnu@twospace{#2}}%
  \ifx\relax#1\relax
    \global\let\nwnu@chaptertoctitle\nwnu@chaptertitle
  \else
    \protected@xdef\nwnu@chaptertoctitle{\nwnu@twospace{#1}}%
  \fi
  \if@mainmatter
    \phantomsection
    \addcontentsline{toc}{chapter}{\nwnu@chaptertoctitle}%
  \fi
  \if@twocolumn
    \@topnewpage[\@makeschapterhead{\nwnu@chaptertitle}]%
  \else
    \@makeschapterhead{\nwnu@chaptertitle}%
    \protected@xdef\leftmark{\nwnu@chaptertitle}%
    \@afterheading
  \fi}

%===========================================================================
% 6. 图、表、公式编号与题注
%===========================================================================
\renewcommand{\tablename}{\bfseries 表}
\renewcommand{\figurename}{\bfseries 图}
\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\renewcommand{\thesubfigure}{(\alph{subfigure})}
\renewcommand{\thesubtable}{(\alph{subtable})}
\renewcommand{\p@subfigure}{\thefigure~}

\captionsetup[figure]{skip=8pt}

% 浮动图表题注样式
\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  \sbox\@tempboxa{\centering\FontSizeFive{#1~~#2}}%
  \ifdim \wd\@tempboxa >\hsize
  \centering\FontSizeFive{#1~~#2} \par
  \else
  \global \@minipagefalse
  \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
  \fi
  \vskip\belowcaptionskip}
\captiondelim{~~~~} % 题注分隔符
% longtable 题注与普通表格保持一致：五号字、无冒号、居中
\setlength{\LTcapwidth}{\textwidth}
\def\LT@makecaption#1#2#3{%
  \LT@mcol\LT@cols c{\hbox to\z@{\hss\parbox[t]\LTcapwidth{%
    \reset@font\FontSizeFive
    \sbox\@tempboxa{#1{#2~~}#3}%
    \ifdim\wd\@tempboxa>\hsize
      #1{#2~~}#3\par
    \else
      \hbox to\hsize{\hfil\box\@tempboxa\hfil}%
    \fi
    \endgraf\vskip\baselineskip}%
  \hss}}}

% 浮动体与题注间距
\renewcommand\arraystretch{1.5}
% 三线表线宽：顶线、底线加粗，中间栏目线用细线
\setlength{\heavyrulewidth}{1.5pt}   % \toprule / \bottomrule
\setlength{\lightrulewidth}{0.75pt}  % \midrule
\setlength{\cmidrulewidth}{0.5pt}    % \cmidrule（多级表头辅助横线）
% 图、表等浮动体与上下文的间距：至少 0.5 个字符
% 正文为 12pt，故 0.5 个字符 = 6pt；minus 0pt 保证不被压缩到下限以下
\setlength{\intextsep}{6pt plus 3pt minus 0pt}     % [h] 浮动体与上下文
\setlength{\textfloatsep}{6pt plus 3pt minus 0pt}  % 页顶/页底浮动体与正文
\setlength{\floatsep}{6pt plus 3pt minus 0pt}      % 相邻浮动体之间
% 题注与浮动体、正文之间同样保持至少 0.5 个字符
\setlength{\abovecaptionskip}{6pt plus 1pt minus 0pt}
\setlength{\belowcaptionskip}{6pt plus 1pt minus 0pt}

\newcommand{\figureReference}[1]{{图~\ref{#1}}}
\newcommand{\tableReference}[1]{{表~\ref{#1}}}

%===========================================================================
% 7. 定理、引理、证明等数学环境
%===========================================================================
% 定理风格：沿用原有格式（楷体正文、加粗楷体标题、章-序号编号）
\newtheoremstyle{nwnuthesis}%
  {5pt}%                段前
  {0pt}%                段后
  {\kaishu}%            正文字体
  {\parindent}%         首行缩进
  {\kaishu\bfseries}%   标题字体
  {:}%                  标题后标点
  { }%                  标题后空格
  {\thmname{#1}\thmnumber{#2}\thmnote{（#3）}}%

\theoremstyle{nwnuthesis}
\newtheorem{theorem}{定理}[chapter]
\newtheorem{lemma}{引理}[chapter]
\newtheorem{axiom}{公理}[chapter]
\newtheorem{proposition}{命题}[chapter]
\newtheorem{corollary}{推论}[chapter]
\newtheorem{definition}{定义}[chapter]
\newtheorem{conjecture}{猜想}[chapter]
\newtheorem{example}{例}[chapter]
\newtheorem{remark}{注}[chapter]

% 章-序号 编号
\renewcommand{\thetheorem}{\arabic{chapter}-\arabic{theorem}}
\renewcommand{\thelemma}{\arabic{chapter}-\arabic{lemma}}
\renewcommand{\theaxiom}{\arabic{chapter}-\arabic{axiom}}
\renewcommand{\theproposition}{\arabic{chapter}-\arabic{proposition}}
\renewcommand{\thecorollary}{\arabic{chapter}-\arabic{corollary}}
\renewcommand{\thedefinition}{\arabic{chapter}-\arabic{definition}}
\renewcommand{\theconjecture}{\arabic{chapter}-\arabic{conjecture}}
\renewcommand{\theexample}{\arabic{chapter}-\arabic{example}}
\renewcommand{\theremark}{\arabic{chapter}-\arabic{remark}}

% 中文证明环境（沿用 amsthm 的 QED 机制）
\renewcommand{\proofname}{证明}
\renewcommand{\qedsymbol}{$\square$}
\renewenvironment{proof}[1][\proofname]{%
  \par\pushQED{\qed}%
  \normalfont\topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep\HeiFont #1：]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

\floatname{algorithm}{算法}
\def\toclevel@algorithm{0}

% 算法输入/输出与步骤之间的分割线（在 \ENSURE 后调用）
\newcommand{\algorithmInputOutputSeparator}{%
  \par\vspace{0.11em}%
  \noindent\hspace*{-\leftmargin}\rule{\textwidth}{0.4pt}%
  \par\vspace{0.9em}}

\renewcommand{\algorithmicrequire}{{\HeiFont\textbf{输入：}}}
\renewcommand{\algorithmicensure}{{\HeiFont\textbf{输出：}}}
\renewcommand{\ALC@linenosize}{\FontSizeFive\bfseries}
\renewcommand{\ALC@linenodelimiter}{.}
% 算法环境的字体与行距（原散落在正文中的 \setstretch、\FontSizeFive 收归此处）
\AtBeginEnvironment{algorithm}{\setstretch{1.5}}
\AtBeginEnvironment{algorithmic}{\FontSizeFive}

\newcommand{\tableCell}[2]{%
  \begin{tabular}{@{}#1@{}}#2
\end{tabular}}

% 表格自适应：仅在超过文字宽度时缩放，否则保持原尺寸
\newenvironment{fitwidth}
  {\begin{adjustbox}{max width=\linewidth}}
  {\end{adjustbox}}

% ---- cleveref：中文交叉引用名称 ----
\RequirePackage{cleveref}
\crefname{chapter}{章}{章}
\crefname{section}{节}{节}
\crefname{subsection}{小节}{小节}
\crefname{figure}{图}{图}
\crefname{table}{表}{表}
\crefname{equation}{式}{式}
\crefname{algorithm}{算法}{算法}
\crefname{theorem}{定理}{定理}
\crefname{lemma}{引理}{引理}
\crefname{corollary}{推论}{推论}
\crefname{definition}{定义}{定义}
\crefname{proposition}{命题}{命题}
\crefname{axiom}{公理}{公理}
\crefname{conjecture}{猜想}{猜想}
\crefname{example}{例}{例}
\crefname{remark}{注}{注}
\crefformat{chapter}{第#2#1#3章}
\crefformat{section}{第#2#1#3节}
\crefformat{subsection}{第#2#1#3小节}
\creflabelformat{equation}{（#1）}

%===========================================================================
% 8. 页眉、页脚与 matter 命令
%===========================================================================
% 页眉中的学校信息：盲审模式下替换为通用名称
\def\nwnu@anonymousheader{硕士学位论文}
\newcommand{\nwnu@runningheader}{%
  \ifnwnu@anonymous\nwnu@anonymousheader\else\nwnu@thesisHeader\fi}
% 章首页
\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyhead[C]{\FontSizeFive\songti\leftmark}
  \fancyfoot[C]{\SongFont\FontSizeFive ~\thepage~}
  \renewcommand\headrulewidth{0.75pt}%
  \renewcommand{\footrulewidth}{0pt}}

% 中文摘要
\fancypagestyle{ChineseAbstractPage}{%
  \fancyhf{}
  \fancyhead[CO]{\zihao{5}\songti 摘\qquad 要}
  \fancyhead[CE]{\FontSizeFive\songti\nwnu@runningheader}
  \fancyfoot[C]{\FontSizeFive\thepage}
  \setcounter{page}{1}%
  \renewcommand{\headrulewidth}{0.75pt}%
  \renewcommand{\footrulewidth}{0pt}}

% 英文摘要
\fancypagestyle{EnglishAbstractPage}{%
  \fancyhf{}
  \fancyhead[CO]{\zihao{5}\songti\bf Abstract}
  \fancyhead[CE]{\FontSizeFive\songti\nwnu@runningheader}
  \fancyfoot[C]{\FontSizeFive\thepage}
  \renewcommand{\headrulewidth}{0.75pt}%
  \renewcommand{\footrulewidth}{0pt}}

% 目录
\fancypagestyle{FrontMatterPage}{%
  \fancyhf{}
  \fancyhead[CO]{\FontSizeFive\songti\leftmark}
  \fancyfoot[C]{\FontSizeFive\thepage}
  \fancyhead[CE]{\FontSizeFive\songti\nwnu@runningheader}
  \renewcommand{\headrulewidth}{0.75pt}%
  \renewcommand{\footrulewidth}{0pt}}

% 正文
\fancypagestyle{MainMatterPage}{%
  \fancyhead[CO]{\FontSizeFive\songti\leftmark}
  \fancyfoot[C]{\SongFont\FontSizeFive ~\thepage~}
  \fancyhead[CE]{\FontSizeFive\songti\nwnu@runningheader}
  \fancyfoot[C]{\SongFont\FontSizeFive ~\thepage~}
  \renewcommand\headrulewidth{0.75pt}}

% 摘要页正文格式
\newenvironment{chineseAbstract}{%
  \thispagestyle{ChineseAbstractPage}%
  \pagestyle{ChineseAbstractPage}%
  \SongFont\FontSizeSmallFour
  \setlength{\baselineskip}{20pt}%
  \setlength{\parindent}{2em}%
}{}
\newenvironment{englishAbstract}{%
  \thispagestyle{EnglishAbstractPage}%
  \pagestyle{EnglishAbstractPage}%
  \setlength{\baselineskip}{20pt}%
  \setlength{\parindent}{1em}%
}{}
\newcommand{\englishAbstractTitle}{\bf\sf Abstract}
\newcommand{\chineseKeywords}[1]{%
  \hypersetup{pdfkeywords={#1}}%
  \global\let\@pdfkeywords\@pdfkeywords
  \vspace{\baselineskip}%
  {\HeiFont\FontSizeSmallFour 关键词：} #1}
\newcommand{\englishKeywords}[1]{%
  \vspace{\baselineskip}%
  \noindent
  {\FontSizeSmallFour\textbf{~~~~Keywords:}} #1}

\renewcommand\frontmatter{%
  \if@openright\cleardoublepage\else\clearpage\fi
  \@mainmatterfalse
  \pagenumbering{Roman}%
  \pagestyle{FrontMatterPage}}

\renewcommand\mainmatter{%
  \if@openright\cleardoublepage\else\clearpage\fi
  \@mainmattertrue
  \pagenumbering{arabic}%
  \pagestyle{MainMatterPage}%
  \defaultFont\sloppy\raggedbottom}

\newcommand\continueMatter{%
  \if@openright\cleardoublepage\else\clearpage\fi
  \@mainmattertrue}

%===========================================================================
% 9. 目录页
%===========================================================================
% 目录页：清页、默认字体、目录、页眉样式
\newcommand{\makeTableOfContents}{%
  \clearpage
  \defaultFont
  \ifXeTeX
    \special{pdf:docinfo<< /Keywords(\@pdfkeywords) >>}%
  \fi
  \begingroup
    \hypersetup{pdfborder={0 0 0}}% 目录条目不加链接高亮
    \tableofcontents
  \endgroup
  \thispagestyle{FrontMatterPage}%
}

%===========================================================================
% 10. 附录格式
%===========================================================================
% 附录编号规则：ABC（默认）/ jiaYiBing / yiErSan
\newcommand{\nwnu@appendixnumbering}{ABC}
\newcommand{\thesisAppendixNumbering}[1]{%
  \ifcsname nwnu@appendixnumber@#1\endcsname
    \def\nwnu@appendixnumbering{#1}%
  \else
    \PackageError{nwnuthesis}{Unknown appendix numbering '#1'}%
      {Use ABC, jiaYiBing, or yiErSan.}%
  \fi}
\newcommand{\nwnu@appendixnumber}[1]{%
  \csname nwnu@appendixnumber@\nwnu@appendixnumbering\endcsname{#1}%
}
\newcommand{\nwnu@appendixnumber@ABC}[1]{\@Alph{#1}}
\newcommand{\nwnu@appendixnumber@jiaYiBing}[1]{%
  \ifcase\numexpr#1-1\relax
    甲\or 乙\or 丙\or 丁\or 戊\or 己\or 庚\or 辛\or 壬\or 癸\else ?\fi}
\newcommand{\nwnu@appendixnumber@yiErSan}[1]{\zhnumber{\number#1}}

\newif\ifnwnu@appendix
\renewcommand\appendix{%
  \par
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \gdef\@chapapp{\appendixname}%
  \gdef\thechapter{\nwnu@appendixnumber{\c@chapter}}%
  \renewcommand{\nwnu@chapterlabel}{附录~\thechapter}%
  \renewcommand{\nwnu@chaptermark}{附录~\thechapter}%
  \nwnu@appendixtrue}

%===========================================================================
% 11. 参考文献版式
%===========================================================================
\renewcommand{\bibname}{参考文献}
\renewenvironment{thebibliography}[1]{%
  \chapter*{\bibname}%
  \FontSizeFive
  \list{\@biblabel{\@arabic\c@enumiv}}%
  {\renewcommand{\makelabel}[1]{##1\hfill}%
    \setlength{\baselineskip}{16pt}%
    \settowidth\labelwidth{0.5cm}%
    \setlength{\labelsep}{0pt}%
    \setlength{\itemindent}{0pt}%
    \setlength{\leftmargin}{\labelwidth+\labelsep}%
    \addtolength{\itemsep}{-0.7em}%
    \usecounter{enumiv}%
    \let\p@enumiv\@empty
  \renewcommand\theenumiv{\@arabic\c@enumiv}}%
  \sloppy\frenchspacing
  \clubpenalty4000%
  \@clubpenalty \clubpenalty
  \widowpenalty4000%
  \interlinepenalty4000%
\sfcode`\.\@m}
{\def\@noitemerr
  {\@latex@warning{Empty `thebibliography' environment}}%
\endlist\frenchspacing}

\addtolength{\bibsep}{5pt}
\setlength{\bibhang}{2em}

% 统一使用 natbib 的行内数字引用
\bibpunct{[}{]}{,}{n}{}{,}

% 生成参考文献：默认字体、样式、目录项、全量列出与 .bib 文件
\newcommand{\makeBibliography}[1]{%
  \defaultFont
  \bibliographystyle{NWNUThesis}%
  \nocite{*}%
  \bibliography{#1}}

%===========================================================================
% 12. 个人简历与研究成果格式
%===========================================================================
\newenvironment{PublicationInfo}{\setlength{\parindent}{0pt}}{}
\newcommand{\publicationSectionFirst}[1]{%
  \qquad{\heiti{\FontSizeFour #1}}\vspace*{0.3em}}
\newcommand{\publicationSection}[1]{%
  \vspace*{1em}\qquad{\heiti{\FontSizeFour #1}}\vspace*{0.3em}}

%===========================================================================
% 13. 封面、原创性声明、版权授权书
%===========================================================================
% 论文信息接口
% 盲审模式开关：\thesisAnoymous{true} 启用，\thesisAnoymous{false} 关闭
\newif\ifnwnu@anonymous
\nwnu@anonymousfalse
\newcommand{\thesisAnoymous}[1]{%
  \def\nwnu@anonymous@value{#1}%
  \def\nwnu@anonymous@true{true}%
  \ifx\nwnu@anonymous@value\nwnu@anonymous@true
    \nwnu@anonymoustrue
  \else
    \def\nwnu@anonymous@false{false}%
    \ifx\nwnu@anonymous@value\nwnu@anonymous@false
      \nwnu@anonymousfalse
    \else
      \PackageError{nwnuthesis}%
        {Invalid value `#1' for \string\thesisAnoymous}%
        {Use true or false.}%
    \fi
  \fi}
\let\thesisAnonymous\thesisAnoymous % 兼容正确拼写
% 盲审模式下跳过指定文件（如致谢、成果页）
\newcommand{\inputIfNotAnonymous}[1]{%
  \ifnwnu@anonymous\else\input{#1}\fi}

% 论文题目：\title{中文题目}{英文题目}
\def\title#1#2{%
  \def\nwnu@chineseTitle{#1}%
  \def\nwnu@englishTitle{#2}}
\def\nwnu@chineseTitle{}
\def\nwnu@englishTitle{}
\def\degreeField#1{\def\nwnu@degreeField{#1}}\def\nwnu@degreeField{}
\def\macroSubject#1{\def\nwnu@macroSubject{#1}}\def\nwnu@macroSubject{}
\def\macroSubjectTitle#1{\def\nwnu@macroSubjectTitle{#1}}\def\nwnu@macroSubjectTitle{}
\def\subjectName#1{\def\nwnu@subjectName{#1}}\def\nwnu@subjectName{}
\def\degreeCategory#1{\def\nwnu@degreeCategory{#1}}\def\nwnu@degreeCategory{}
\def\disciplineAndMajor#1{\def\nwnu@disciplineAndMajor{#1}}\def\nwnu@disciplineAndMajor{}
\def\researchDirection#1{\def\nwnu@researchDirection{#1}}\def\nwnu@researchDirection{}
\def\specialProgram#1{\def\nwnu@specialProgram{#1}}\def\nwnu@specialProgram{}
\def\authorName#1{\def\nwnu@authorName{#1}}\def\nwnu@authorName{}
\def\authorTitle#1{\def\nwnu@authorTitle{#1}}\def\nwnu@authorTitle{}
\def\supervisorName#1{\def\nwnu@supervisorName{#1}}\def\nwnu@supervisorName{}
\def\supervisorTitle#1{\def\nwnu@supervisorTitle{#1}}\def\nwnu@supervisorTitle{}
\def\nwnu@dateChinese{}
\def\nwnu@signatureDate{}
\def\unitTitle#1{\def\nwnu@unitTitle{#1}}\def\nwnu@unitTitle{}
\def\declarationTitle#1{\def\nwnu@declarationTitle{#1}}\def\nwnu@declarationTitle{}
\def\authorInformationTitle#1{\def\nwnu@authorInformationTitle{#1}}\def\nwnu@authorInformationTitle{}

\def\degreeHeading#1{\def\nwnu@degreeHeading{#1}}\def\nwnu@degreeHeading{}
\def\degreeSubheading#1{\def\nwnu@degreeSubheading{#1}}\def\nwnu@degreeSubheading{}

\def\copyrightAuthorizationTitle#1{\def\nwnu@copyrightAuthorizationTitle{#1}}\def\nwnu@copyrightAuthorizationTitle{}
\def\copyrightAuthorizationContentA#1{\def\nwnu@copyrightAuthorizationContentA{#1}}\def\nwnu@copyrightAuthorizationContentA{}
\def\copyrightAuthorizationContentB#1{\def\nwnu@copyrightAuthorizationContentB{#1}}\def\nwnu@copyrightAuthorizationContentB{}
\def\declarationHeader#1{\def\nwnu@declarationHeader{#1}}\def\nwnu@declarationHeader{}

\def\declarationContent#1{\def\nwnu@declarationContent{#1}}\def\nwnu@declarationContent{}
\def\originalityStatementTitle#1{\def\nwnu@originalityStatementTitle{#1}}\def\nwnu@originalityStatementTitle{}
\def\originalityStatementContent#1{\def\nwnu@originalityStatementContent{#1}}\def\nwnu@originalityStatementContent{}
\def\authorizationContentOne#1{\def\nwnu@authorizationContentOne{#1}}\def\nwnu@authorizationContentOne{}
\def\authorizationContentTwo#1{\def\nwnu@authorizationContentTwo{#1}}\def\nwnu@authorizationContentTwo{}
\def\authorizationContentThree#1{\def\nwnu@authorizationContentThree{#1}}\def\nwnu@authorizationContentThree{}
\def\authorizationAddendum#1{\def\nwnu@authorizationAddendum{#1}}\def\nwnu@authorizationAddendum{}
\def\ownerSignatureLabel#1{\def\nwnu@ownerSignatureLabel{#1}}\def\nwnu@ownerSignatureLabel{}
\def\authorSignatureLabel#1{\def\nwnu@authorSignatureLabel{#1}}\def\nwnu@authorSignatureLabel{}
\def\supervisorSignatureLabel#1{\def\nwnu@supervisorSignatureLabel{#1}}\def\nwnu@supervisorSignatureLabel{}
\def\signatureDateLabel#1{\def\nwnu@signatureDateLabel{#1}}\def\nwnu@signatureDateLabel{}

\def\thesisHeader#1{\def\nwnu@thesisHeader{#1}}\def\nwnu@thesisHeader{}
\def\confidentialityLevel#1{\def\nwnu@confidentialityLevel{#1}}\def\nwnu@confidentialityLevel{}
\def\documentNumber#1{\def\nwnu@documentNumber{#1}}\def\nwnu@documentNumber{}
\def\classificationNumber#1{\def\nwnu@classificationNumber{#1}}\def\nwnu@classificationNumber{}
\def\udcNumber#1{\def\nwnu@udcNumber{#1}}\def\nwnu@udcNumber{}
\def\classificationName#1{\def\nwnu@classificationName{#1}}\def\nwnu@classificationName{}
\def\practiceSupervisorName#1{\def\nwnu@practiceSupervisorName{#1}}\def\nwnu@practiceSupervisorName{}
\def\practiceSupervisorNameEnglish#1{\def\nwnu@practiceSupervisorNameEnglish{#1}}\def\nwnu@practiceSupervisorNameEnglish{}
\def\defenseDate#1{\def\nwnu@defenseDate{#1}}\def\nwnu@defenseDate{}

% 学位类型配置：master（默认）/ doctor
\newcommand{\thesisDegreeType}[1]{%
  \ifcsname nwnu@degree@#1\endcsname
    \csname nwnu@degree@#1\endcsname
  \else
    \PackageError{nwnuthesis}{Unknown thesis degree type}{Use master or doctor.}%
  \fi}
\newcommand{\nwnu@degree@master}{%
  \degreeHeading{硕~士~学~位~论~文}%
  \thesisHeader{西北师范大学硕士学位论文}%
  \def\nwnu@anonymousheader{硕士学位论文}}
\newcommand{\nwnu@degree@doctor}{%
  \degreeHeading{博~士~学~位~论~文}%
  \thesisHeader{西北师范大学博士学位论文}%
  \def\nwnu@anonymousheader{博士学位论文}}

% 固定封面字段
\thesisDegreeType{master}
\degreeSubheading{（专~业~学~位）}

% 英文内封
\def\authorNameEnglish#1{\def\nwnu@authorNameEnglish{#1}}\def\nwnu@authorNameEnglish{}
\def\degreeNameEnglish#1{\def\nwnu@degreeNameEnglish{#1}}\def\nwnu@degreeNameEnglish{}
\def\majorNameEnglish#1{\def\nwnu@majorNameEnglish{#1}}\def\nwnu@majorNameEnglish{}
\def\degreeType#1{\def\nwnu@degreeType{#1}}\def\nwnu@degreeType{}
\def\className#1{\def\nwnu@className{#1}}\def\nwnu@className{}
\def\majorFieldEnglish#1{\def\nwnu@majorFieldEnglish{#1}}\def\nwnu@majorFieldEnglish{}
\def\universityNameEnglish#1{\def\nwnu@universityNameEnglish{#1}}\def\nwnu@universityNameEnglish{}
\def\supervisorNameEnglish#1{\def\nwnu@supervisorNameEnglish{#1}}\def\nwnu@supervisorNameEnglish{}
\def\nwnu@dateEnglish{}

% 统一日期接口：\thesisDate{yyyy-mm-dd}
\zhnumsetup{time=Chinese}
\ExplSyntaxOn
\cs_new:Npn \nwnu_english_month:n #1
  {
    \int_case:nn {#1}
      {
        {1}{January} {2}{February} {3}{March} {4}{April}
        {5}{May} {6}{June} {7}{July} {8}{August}
        {9}{September} {10}{October} {11}{November} {12}{December}
      }
  }
\seq_new:N \l_nwnu_date_seq
\tl_new:N \l_nwnu_date_year_tl
\tl_new:N \l_nwnu_date_month_tl
\tl_new:N \l_nwnu_date_day_tl
\tl_new:N \l_nwnu_date_monthpad_tl
\tl_new:N \l_nwnu_date_daypad_tl
\tl_new:N \l_nwnu_date_out_tl
\cs_new_protected:Npn \thesisDate #1
  {
    \seq_set_split:Nnn \l_nwnu_date_seq {-} {#1}
    \tl_set:Nx \l_nwnu_date_year_tl { \seq_item:Nn \l_nwnu_date_seq {1} }
    \tl_set:Nx \l_nwnu_date_month_tl { \seq_item:Nn \l_nwnu_date_seq {2} }
    \tl_set:Nx \l_nwnu_date_day_tl { \seq_item:Nn \l_nwnu_date_seq {3} }
    \tl_trim_spaces:N \l_nwnu_date_year_tl
    \tl_trim_spaces:N \l_nwnu_date_month_tl
    \tl_trim_spaces:N \l_nwnu_date_day_tl
    \tl_if_empty:NT \l_nwnu_date_day_tl
      { \tl_set:Nn \l_nwnu_date_day_tl {1} }
    \cs_gset:Npx \nwnu@dateChinese
      {
        \zhdigits{ \l_nwnu_date_year_tl } 年
        \zhnumber{ \int_eval:n { \l_nwnu_date_month_tl } } 月
      }
    \tl_clear:N \l_nwnu_date_out_tl
    \tl_put_right:Nx \l_nwnu_date_out_tl
      { \nwnu_english_month:n { \int_eval:n { \l_nwnu_date_month_tl } } }
    \tl_put_right:Nn \l_nwnu_date_out_tl { ~ }
    \tl_put_right:Nx \l_nwnu_date_out_tl { \l_nwnu_date_year_tl }
    \cs_gset:Npx \nwnu@dateEnglish { \l_nwnu_date_out_tl }
    % 声明页落款日期：yyyy 年 mm 月 dd 日（阿拉伯数字，两位补零）
    \tl_set:Nx \l_nwnu_date_monthpad_tl
      { \int_eval:n { \l_nwnu_date_month_tl } }
    \int_compare:nNnT { \l_nwnu_date_monthpad_tl } < {10}
      { \tl_put_left:Nn \l_nwnu_date_monthpad_tl {0} }
    \tl_set:Nx \l_nwnu_date_daypad_tl
      { \int_eval:n { \l_nwnu_date_day_tl } }
    \int_compare:nNnT { \l_nwnu_date_daypad_tl } < {10}
      { \tl_put_left:Nn \l_nwnu_date_daypad_tl {0} }
    \cs_gset:Npx \nwnu@signatureDate
      {
        \l_nwnu_date_year_tl \hskip0.3em 年 \hskip0.3em
        \l_nwnu_date_monthpad_tl \hskip0.3em 月 \hskip0.3em
        \l_nwnu_date_daypad_tl \hskip0.3em 日
      }
  }
\ExplSyntaxOff

% 论文索引信息（key-value 接口）
\ExplSyntaxOn
\keys_define:nn { nwnu / thesisindex }
  {
    classificationNumber .code:n = { \classificationNumber{#1} },
    udcNumber            .code:n = { \udcNumber{#1} },
    confidentialityLevel .code:n = { \confidentialityLevel{#1} },
    documentNumber       .code:n = { \documentNumber{#1} },
  }
\NewDocumentCommand{\thesisIndex}{m}
  { \keys_set:nn { nwnu / thesisindex } {#1} }
\ExplSyntaxOff

% 专业学位 / 学术学位作者信息（key-value 接口，二选一）
\newif\ifnwnu@academicdegree
\ExplSyntaxOn
\keys_define:nn { nwnu / authorinfo }
  {
    authorName                    .code:n = { \authorName{#1} },
    supervisorName                .code:n = { \supervisorName{#1} },
    practiceSupervisorName        .code:n = { \practiceSupervisorName{#1} },
    practiceSupervisorNameEnglish .code:n = { \practiceSupervisorNameEnglish{#1} },
    degreeCategory                .code:n = { \degreeCategory{#1} },
    degreeField                   .code:n = { \degreeField{#1} },
    authorNameEnglish             .code:n = { \authorNameEnglish{#1} },
    supervisorNameEnglish         .code:n = { \supervisorNameEnglish{#1} },
    degreeNameEnglish             .code:n = { \degreeNameEnglish{#1} },
    specialProgram                .code:n = { \specialProgram{#1} },
  }
\NewDocumentCommand{\AuthorInformationForProfessionalDegree}{m}
  {
    \nwnu@academicdegreefalse
    \degreeSubheading{（专~业~学~位）}
    \keys_set:nn { nwnu / authorinfo } {#1}
  }

\keys_define:nn { nwnu / academicinfo }
  {
    authorName            .code:n = { \authorName{#1} },
    supervisorName        .code:n = { \supervisorName{#1} },
    disciplineAndMajor    .code:n = { \disciplineAndMajor{#1} },
    researchDirection     .code:n = { \researchDirection{#1} },
    authorNameEnglish     .code:n = { \authorNameEnglish{#1} },
    supervisorNameEnglish .code:n = { \supervisorNameEnglish{#1} },
    degreeNameEnglish     .code:n = { \degreeNameEnglish{#1} },
    specialProgram        .code:n = { \specialProgram{#1} },
  }
\NewDocumentCommand{\AuthorInformationForAcademicDegree}{m}
  {
    \nwnu@academicdegreetrue
    \degreeSubheading{（学~术~学~位）}
    \keys_set:nn { nwnu / academicinfo } {#1}
  }
\ExplSyntaxOff

% 原创性声明与版权使用授权书的固定内容
\long\def\setupDeclarationPages{%
  \originalityStatementTitle{西北师范大学学位论文原创性声明}%
  \declarationHeader{~~~~~~~~}%
  \originalityStatementContent{%
    本人郑重声明：所呈交的学位论文是本人在导师的指导下独立进行研究工作所取得的成果。除文中已经注明引用的内容外，本论文不含任何其他个人或集体已经发表或撰写过的作品成果。对本文的研究做出重要贡献的个人和集体，均已在文中以明确方式标明。因本学位论文引起的法律后果完全由本人承担。%
  }%
  \copyrightAuthorizationTitle{西北师范大学学位论文版权使用授权书}%
  \copyrightAuthorizationContentA{%
    本学位论文作者完全了解西北师范大学有关保留、使用学位论文的规定，有权保留并向国家有关部门或机构送交论文的纸质版和电子版，允许论文被查阅和借阅。本人授权西北师范大学可以将学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存、汇编学位论文，可以公开学位论文的全部或部分内容。%
  }%
  \copyrightAuthorizationContentB{（保密的学位论文在解密后适用本授权书）}%
  \ownerSignatureLabel{学位论文作者签名：}%
  \supervisorSignatureLabel{导师签名：}%
  \signatureDateLabel{签字日期：}%
}

\newlength{\coverTitleWidth}
\newlength{\coverTitleAWidth}
\newlength{\coverTitleBWidth}
\newlength{\coverTitleCWidth}

% 封面（含中文封面、英文内封、原创性声明、版权授权书）
\def\makeCover{%
  \hypersetup{
    pdftitle    = {\nwnu@chineseTitle},
    pdfauthor   = {\ifnwnu@anonymous\else\nwnu@authorName\fi},
    pdfsubject  = {\ifnwnu@anonymous 学位论文\else
      \nwnu@thesisHeader（\ifnwnu@academicdegree 学术学位\else 专业学位\fi）\fi},
    pdfcreator  = {nwnuthesis.cls},
    pdfproducer = {XeLaTeX}
  }%
  \phantomsection
  \pdfbookmark[-1]{\nwnu@chineseTitle}{thesisTitle}

  \begin{titlepage}
    \begin{center}

      \ifnwnu@anonymous
        \vspace*{1.2cm}
      \else
        \setlength{\coverTitleWidth}{1.6cm}
        {
          \begin{spacing}{2.1}
            \begin{tabular}{@{}p{2.2cm}c@{\hspace{.5cm}}clc}

              \FontSizeFour\FangSongFont{~~分~类~号}&\underline{\makebox[\coverTitleWidth][c]{\nwnu@classificationNumber}}&\qquad
              \qquad \qquad \qquad \qquad \qquad \qquad &
              \FontSizeFour\FangSongFont{密~级}&  \underline{\makebox[\coverTitleWidth][c]{\nwnu@confidentialityLevel}}\\
              \FontSizeFour\FangSongFont{~~U~~D~~C}&
              \underline{\makebox[\coverTitleWidth][c]{\nwnu@udcNumber}}&\qquad
              \qquad \qquad \qquad \qquad \qquad \qquad &
              \FontSizeFour\FangSongFont{编~号}&
              \underline{\makebox[\coverTitleWidth][c]{\FontSizeFour\FangSongFont\nwnu@documentNumber}} \\
            \end{tabular}
          \end{spacing}
        }
        % 西北师范大学 logo
        \begin{figure}[h]
          \centering
          \vspace*{0.6cm}
          \includegraphics[width=0.4\textwidth]{assets/logo}
        \end{figure}
      \fi
      % 硕士学位论文
      \vspace*{0.3cm}
      {\SongFont\FontSizeTwo\nwnu@degreeHeading}\\
      \vspace{0.4\baselineskip}

      {\SongFont\FontSizeThree\nwnu@degreeSubheading}

      \vspace*{1cm}

      % 论文标题
      \begin{center}
        \begin{spacing}{1.5}
          \KaiFont \FontSizeOne \nwnu@chineseTitle
        \end{spacing}
      \end{center}

      \vspace{\baselineskip}
      \ifnwnu@anonymous
        \vspace*{2.5\baselineskip}
        {\FontSizeThree\HeiFont{\nwnu@dateChinese}}
      \else
        \setlength{\coverTitleWidth}{6.0cm}
        \setlength{\coverTitleAWidth}{5.0cm}
        \setlength{\coverTitleBWidth}{5.68cm}
        \setlength{\coverTitleCWidth}{5.9cm}
        {
          % 毕业生信息
          \begin{spacing}{2.0}
            \FontSizeFour\SongFont {研~~~~究~~~~生~~~~姓~~~~名：}
            \FontSizeFour\SongFont\underline{\makebox[\coverTitleWidth][c]{\nwnu@authorName}} \\
            \FontSizeFour\SongFont{指导教师姓名、职称：}
            \FontSizeFour\SongFont\underline{\makebox[\coverTitleWidth][c]{\nwnu@supervisorName}} \\
            \ifnwnu@academicdegree
              \FontSizeFour\SongFont{一~级~学~科、专~业~名~称：}
              \FontSizeFour\SongFont\underline{\makebox[\coverTitleBWidth][c]{\nwnu@disciplineAndMajor}} \\
              \FontSizeFour\SongFont{研~~~~~~~究~~~~~~~方~~~~~~~向：}
              \FontSizeFour\SongFont\underline{\makebox[\coverTitleBWidth][c]{\nwnu@researchDirection}} \\
            \else
              \FontSizeFour\SongFont{实践指导教师姓名、职称：}
              \FontSizeFour\SongFont\underline{\makebox[\coverTitleAWidth][l]{\quad~\nwnu@practiceSupervisorName}} \\
              \FontSizeFour\SongFont {专~~~业~~~学~~~位~~~类~~~别：}
              \FontSizeFour\SongFont\underline{\makebox[\coverTitleBWidth][c]{\nwnu@degreeCategory}} \\
              \FontSizeFour\SongFont {专~~~业~~~学~~~位~~~领~~~域：}
              \FontSizeFour\SongFont\underline{\makebox[\coverTitleBWidth][c]{\nwnu@degreeField}} \\
            \fi
            \FontSizeFour\SongFont{专~~~~~~~项~~~~~~~计~~~~~~~划：}
            \FontSizeFour\SongFont\underline{\makebox[\coverTitleCWidth][l]{\qquad\nwnu@specialProgram}}\\
            \vspace{2.0\baselineskip}

            \FontSizeThree\HeiFont{\makebox[\coverTitleWidth][l]{~~~~~~~~~~\nwnu@dateChinese}}
            \\

          \end{spacing}
        }
      \fi
    \end{center}

    % 英文内封
    \clearpage
    \thispagestyle{empty}

    \begin{center}
      \qquad\\
      \vspace*{2.1cm}
      \begin{spacing}{1.5}
        \FontSizeTwenty\bfseries\nwnu@englishTitle
      \end{spacing}

      \begin{spacing}{2.0}
        \vspace*{1.85\baselineskip}
        \FontSizeFour
        \ifnwnu@anonymous
          A Thesis Submitted\\
        \else
          A Thesis Submitted to\\
          Northwest Normal University\\
        \fi
        in partial fulfillment of the requirement\\
        for the degree of\\
        \nwnu@degreeNameEnglish
        \ifnwnu@anonymous\else
          \\
          by\\
          \nwnu@authorNameEnglish \\
          Supervisor: \nwnu@supervisorNameEnglish
          \ifnwnu@academicdegree\else
            \\Supervisor for Practice Guiding: \nwnu@practiceSupervisorNameEnglish
          \fi
        \fi

        \vspace*{3\baselineskip}
        \FontSizeThree\nwnu@dateEnglish

      \end{spacing}
    \end{center}

  \end{titlepage}

  \ifnwnu@anonymous\else
  % 学位论文原创性声明
  \clearpage
  \thispagestyle{empty}
  \begin{center}\HeiFont\FontSizeSmallTwo{\nwnu@declarationHeader}
  \end{center}\par
  \vspace{2.8\baselineskip}

  \begin{center}\HeiFont\FontSizeSmallTwo{\nwnu@originalityStatementTitle}
  \end{center}\par
  \vspace{1.8\baselineskip}

  {
    \linespread{2.0}
    \SongFont\FontSizeFour{\nwnu@originalityStatementContent}\par
  }
  \vspace{2.55\baselineskip}
  \begin{flushright}
    \SongFont\FontSizeFour
    \begin{tabular}{@{}l@{}}
      \nwnu@ownerSignatureLabel\makebox[3cm][s]{} \\[0.6\baselineskip]
      \nwnu@supervisorSignatureLabel\makebox[3cm][s]{} \\[0.6\baselineskip]
      \nwnu@signatureDateLabel\hspace{0.5em}\nwnu@signatureDate
    \end{tabular}
  \end{flushright}

  % 学位论文版权使用授权书
  \clearpage
  \thispagestyle{empty}
  \begin{center}\HeiFont\FontSizeSmallTwo{\nwnu@declarationHeader}
  \end{center}\par
  \vspace{2.5\baselineskip}

  \begin{center}\HeiFont\FontSizeSmallTwo{\nwnu@copyrightAuthorizationTitle}
  \end{center}\par
  \vspace{2\baselineskip}
  {
    \linespread{2.0}
    \SongFont\FontSizeFour{\nwnu@copyrightAuthorizationContentA}\par
    \SongFont\FontSizeFour{\nwnu@copyrightAuthorizationContentB}\par
  }
  \vspace{2\baselineskip}
  \begin{flushright}
    \SongFont\FontSizeFour
    \begin{tabular}{@{}l@{}}
      \nwnu@ownerSignatureLabel\makebox[3cm][s]{} \\[0.6\baselineskip]
      \nwnu@signatureDateLabel\hspace{0.5em}\nwnu@signatureDate
    \end{tabular}
  \end{flushright}
  \fi

  \clearpage
  \thispagestyle{empty}%
}

\endinput
