# 西北师范大学学位论文 LaTeX 模板（NWNUThesis）

面向西北师范大学硕士/博士学位论文的 LaTeX 模板，基于 `ctex` + XeLaTeX，内置封面、声明页、中文摘要、英文摘要、目录、页眉页脚、定理环境、算法环境、参考文献与成果页等版式。

仓库内的 `main.tex` 是一篇**可直接编译的示例论文**（主题：面向边缘智能的分布式图神经网络推理），用于演示模板各项功能。将示例内容替换为你自己的论文即可。

---

## 1. 模板特性

- **版式完整**：中文封面、英文内封、原创性声明、版权授权书、摘要、目录、正文、参考文献、致谢、成果页。
- **中文字体本地化**：字体文件位于 `assets/fonts/`，不依赖系统安装的字体；XeLaTeX 下自动调用。
- **数学与定理**：`amsthm` 定理环境，章节内编号（如“定理 3-1”），支持证明环境。
- **算法排版**：`algorithm` + `algorithmic`，输入/输出自动显示为“输入：/输出：”，带行号。
- **图表支持**：`booktabs`、`multirow`、`multicolumn`、`tabularx`、`longtable`、`subfigure`。
- **交叉引用**：`cleveref` 中文引用名，`\cref{}` 自动输出“图 4-1”“式 (3-2)”“算法 3.1”。
- **参考文献**：`natbib` + `NWNUThesis.bst`，数字引用 `[1]`，按正文引用顺序编号。
- **一键编译**：提供 `latexmkrc`、`Makefile`、`pdfmake.bat` 与 VS Code LaTeX Workshop 配置。

---

## 2. 环境要求

| 依赖 | 说明 |
|---|---|
| TeX 发行版 | TeX Live 2023 及以上（或 MiKTeX），需包含 `ctex`、`xeCJK`、`titlesec`、`tocloft`、`cleveref`、`natbib` 等宏包 |
| 编译引擎 | **XeLaTeX**（模板默认，必须） |
| 辅助工具 | `latexmk`、`bibtex` |
| 可选 | GNU Make、VS Code + LaTeX Workshop |

> 模板在 XeLaTeX 下使用 `assets/fonts/` 中的宋体、黑体、楷体、仿宋与 Times 字体；请勿改用 pdfLaTeX。

---

## 3. 快速开始

### 方式一：latexmk（推荐）

```bash
latexmk -xelatex main.tex
```

仓库根目录的 `latexmkrc` 已配置：

- 使用 XeLaTeX；
- 中间文件统一放入 `.tmp/`；
- 启动时自动创建 `.tmp/`，避免 “Could not find file '.tmp'”。

生成的 `main.pdf` 位于仓库根目录。

### 方式二：Make

```bash
make          # 编译
make clean    # 清理中间文件，保留 PDF
make cleanall # 清理中间文件与 PDF
```

### 方式三：Windows 批处理

双击或在命令行运行：

```bat
pdfmake.bat
```

### 方式四：VS Code

安装 **LaTeX Workshop** 扩展后直接打开 `main.tex`，选择 `latexmk` 配方编译。仓库已提供 `.vscode/settings.json`。

手动编译会把中间文件放在仓库根目录，可用 `clean.bat` 清理。正常情况下执行一次 `latexmk` 即可自动完成上述所有步骤。

---

## 4. 目录结构

```text
.
├── main.tex                     # 主文件：论文信息 + 章节组织
├── nwnuthesis.cls               # 文档类：版式、字体、定理、算法等
├── NWNUThesis.bst               # 参考文献样式（GB/T 7714 风格）
├── references.bib               # 参考文献数据库
├── latexmkrc                    # latexmk 配置（XeLaTeX + .tmp）
├── Makefile                     # make 构建脚本
├── pdfmake.bat / clean.bat      # Windows 构建 / 清理脚本
├── abstracts/
│   ├── chinese.tex              # 中文摘要与关键词
│   └── english.tex              # 英文摘要与关键词
├── chapters/
│   ├── chapter01.tex ... chapter05.tex
│   └── conclusion.tex           # 结论（不编号章节）
├── appendix/
│   ├── appendixA.tex
│   └── appendixB.tex
├── backmatter/
│   ├── acknowledgements.tex     # 致谢
│   └── publications.tex         # 个人简历、论文与成果
├── figures/                     # 插图（PDF/PNG/JPG）
├── assets/
│   ├── fonts/                   # 本地中英文字体
│   └── logo.pdf                 # 校徽
└── .vscode/settings.json        # LaTeX Workshop 配置
```

---

## 5. 论文信息配置

所有封面与页眉信息集中在 `main.tex` 顶部，按需修改即可。

### 5.1 基本配置

```latex
\documentclass{nwnuthesis}

% 学位类型：master（硕士）/ doctor（博士）
\thesisDegreeType{master}

% 附录编号：ABC / jiaYiBing（甲乙丙）/ yiErSan（一二三）
\thesisAppendixNumbering{ABC}

% 盲审模式：true 时隐藏索引信息、作者信息块、封面 logo、声明页、致谢与成果页
\thesisAnoymous{false}

% 封面右上/左上信息
\thesisIndex{
  classificationNumber = {TP391.4}, % 分类号
  udcNumber            = {004.8},   % UDC
  confidentialityLevel = {公开},    % 密级
  documentNumber       = 10736,     % 编号
}

\title{面向边缘智能的分布式图神经网络通信高效推理方法研究}{Communication-Efficient Distributed Graph Neural Network Inference for Edge Intelligence}
\thesisDate{2027-05-30}             % 封面日期（yyyy-mm-dd）
```

`\thesisDate` 会自动生成中文日期（如“二〇二七年五月”）和英文日期（如“May 2027”）。

`\thesisAnoymous{true}` 启用盲审模式：隐藏封面索引信息、中文封面作者信息块、
英文内封中的学校名称、作者与导师信息，页眉中的学校名称替换为“硕士学位论文”
（博士为“博士学位论文”），移除封面 logo、原创性声明与版权授权书、致谢、
个人简历与成果页，并清空 PDF 元数据中的作者信息。

### 5.2 专硕 / 学硕信息块（二选一）

如果你是专硕，可在 `main.tex` 启用专业学位信息（当前启用）：

```latex
\AuthorInformationForProfessionalDegree{
  authorName                    = 李伟明,
  supervisorName                = 张伟明~~教授,
  practiceSupervisorName        = 王伟明~~高级工程师,
  practiceSupervisorNameEnglish = Senior Engineer Wang Weimin,
  degreeCategory                = 电子信息,
  degreeField                   = 计算机技术,
  authorNameEnglish             = Li Weiming,
  supervisorNameEnglish         = Professor Zhang Weiming,
  degreeNameEnglish             = Master of Electronic Information / Education,
  specialProgram                = {},
}
```

如果你是学硕，先移除掉专硕块后启用学术学位信息：

```latex
\AuthorInformationForAcademicDegree{
  authorName            = 李伟明,
  supervisorName        = 张伟明~~教授,
  disciplineAndMajor    = 数学、基础数学,
  researchDirection     = 偏微分方程,
  authorNameEnglish     = Li Weiming,
  supervisorNameEnglish = Professor Zhang Weiming,
  degreeNameEnglish     = Master of Science,
  specialProgram        = {},
}
```

`~~` 为两个不可断行空格，用于控制封面字段的间距。

### 5.3 声明页

```latex
\setupDeclarationPages
```

自动生成“学位论文原创性声明”和“学位论文版权使用授权书”，无需手动排版。

---

## 6. 写作指南

### 6.1 章节组织

`main.tex` 的正文部分如下：

```latex
\begin{document}
\frontmatter
\makeCover

\input{abstracts/chinese}
\input{abstracts/english}

\makeTableOfContents

\mainmatter
\input{chapters/chapter01}
...
\input{chapters/chapter05}
\input{chapters/conclusion}

\input{backmatter/acknowledgements}
\appendix
\input{appendix/appendixA}
\input{appendix/appendixB}

\makeBibliography{references}
\input{backmatter/publications}
\end{document}
```

新增一章时，创建 `chapters/chapter06.tex`，在第一行写 `\chapter{章标题}`，并在 `\input{chapters/chapter05}` 之后加入 `\input{chapters/chapter06}`。结论使用 `\chapter*{结\quad 论}`，不参与章节编号。

### 6.2 摘要

`abstracts/chinese.tex`：

```latex
\chapter*{摘\quad 要}
\begin{chineseAbstract}
……正文……
\chineseKeywords{边缘智能；图神经网络；分布式推理}
\end{chineseAbstract}
```

`abstracts/english.tex`：

```latex
\chapter*{\englishAbstractTitle}
\begin{englishAbstract}
... text ...
\englishKeywords{edge intelligence; graph neural network}
\end{englishAbstract}
```

### 6.3 插图

- 将图片放入 `figures/`，`graphicx` 已把该目录设为默认搜索路径；
- 引用时**不要写扩展名**，优先使用 PDF 矢量图；
- 单图与子图示例：

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{edge-arch}
  \caption{DAGP 分布式图神经网络推理框架}\label{fig:dagp-arch}
\end{figure}

\begin{figure}[htbp]
  \centering
  \subfigure[训练损失]{\label{fig:loss}
    \includegraphics[width=0.47\textwidth]{conv-loss}}
  \hfill
  \subfigure[测试准确率]{\label{fig:acc}
    \includegraphics[width=0.47\textwidth]{conv-acc}}
  \caption{收敛性能对比}\label{fig:convergence}
\end{figure}
```

> 用 matplotlib 绘图时，建议设置 `pdf.fonttype = 42` 嵌入 TrueType 字体；中文标签需显式指定中文字体（如 SimSun），否则会出现方框。

### 6.4 表格

模板已加载 `booktabs`、`multirow`、`multicolumn`、`tabularx`、`longtable`。
三线表线宽已统一设置：顶线、底线为 1.5pt，表头下方的中间线为 0.75pt，
多级表头的辅助横线（`\cmidrule`）为 0.5pt，无需在正文中单独调整。

三线表：

```latex
\begin{table}[htbp]
  \centering
  \caption{不同方法的推理性能}\label{tab:main}
  \begin{tabular}{lccc}
    \toprule
    方法 & 准确率 (\%) & 通信量 (MB) & 轮数 \\
    \midrule
    FedGCN & 80.2 & 48.6 & 52 \\
    DAGP   & \textbf{82.3} & \textbf{12.8} & 39 \\
    \bottomrule
  \end{tabular}
\end{table}
```

合并单元格时可使用模板提供的 `\tableCell{宽度}{内容}`（内部嵌套一个 `tabular`）：

```latex
\multirow{2}{*}{\tableCell{2cm}{第一行\\第二行}} & ... \\
```

超宽表格可套用 `fitwidth` 环境（仅在超过版心宽度时缩放）：

```latex
\begin{fitwidth}
  \begin{tabular}{...}
    ...
  \end{tabular}
\end{fitwidth}
```

跨页表格用 `longtable`，并配合 `\endfirsthead`、`\endhead`、`\endfoot` 设置续页表头，示例见 `appendix/appendixB.tex`。

### 6.5 公式、定理与证明

模板定义的环境：`theorem`、`lemma`、`axiom`、`proposition`、`corollary`、`definition`、`conjecture`、`example`、`remark`、`proof`，均按章编号（如“定理 3-1”）。

```latex
\begin{definition}[图与图信号]\label{def:graph-signal}
设 $\mathcal{G}=(\mathcal{V},\mathcal{E},\mathbf{A})$ 为无向图……
\end{definition}

\begin{lemma}[下降引理]\label{lem:descent}
设 $f$ 为 $L$-光滑函数，则
\begin{equation}\label{eq:descent}
  f(\mathbf{y}) \le f(\mathbf{x})
  + \langle \nabla f(\mathbf{x}), \mathbf{y}-\mathbf{x}\rangle
  + \frac{L}{2}\|\mathbf{y}-\mathbf{x}\|_2^2 .
\end{equation}
\end{lemma}

\begin{proof}
由微积分基本定理……
\end{proof}
```

多行推导使用 `align`，不需要编号的行加 `\notag`。公式标签建议使用 `eq:` 前缀。

### 6.6 算法

```latex
\begin{algorithm}[htbp]
  \caption{度感知平衡图划分}\label{alg:partition}
  \begin{algorithmic}[1]
    \REQUIRE 图 $\mathcal{G}=(\mathcal{V},\mathcal{E})$，设备数 $K$
    \ENSURE 子图集合 $\{\mathcal{V}_i\}_{i=1}^{K}$
    \algorithmInputOutputSeparator
    \STATE 计算节点度并按度降序排序
    \FOR{$v\in\mathcal{V}$}
      \STATE 将 $v$ 分配给当前负载最小的子图
    \ENDFOR
    \RETURN $\{\mathcal{V}_i\}_{i=1}^{K}$
  \end{algorithmic}
\end{algorithm}
```

`\REQUIRE` / `\ENSURE` 会自动显示为“输入：/输出：”，`\algorithmInputOutputSeparator` 生成输入输出与算法主体之间的横线。

### 6.7 交叉引用

统一使用 `cleveref`，不要手写“图 3-1”“式 (3-2)”：

```latex
如\cref{fig:dagp-arch}所示，算法流程分为四个阶段。
由\cref{eq:conv-bound}可得……
\cref{thm:convergence}的证明见\cref{app:proof}。
```

推荐标签前缀：

| 前缀 | 对象 |
|---|---|
| `fig:` | 图 |
| `tab:` | 表 |
| `eq:` | 公式 |
| `alg:` | 算法 |
| `thm:` / `lem:` / `def:` | 定理 / 引理 / 定义 |
| `sec:` / `app:` | 节 / 附录 |

### 6.8 参考文献

1. 在 `references.bib` 中添加 BibTeX 条目；
2. 正文中使用 `\cite{key}`，模板会输出 `[n]` 并按引用顺序编号；
3. 文末通过 `\makeBibliography{references}` 生成参考文献。

```latex
图神经网络通过消息传递聚合邻居信息\cite{kipf2017gcn,hamilton2017graphsage}。
```

注意：`\makeBibliography` 内部使用了 `\nocite{*}`，即 **`.bib` 中的所有条目都会出现在参考文献表中**。不再引用的条目请及时从 `references.bib` 删除，避免出现“未引用文献”。

### 6.9 附录

```latex
\appendix
\input{appendix/appendixA}
\input{appendix/appendixB}
```

附录章标题使用 `\chapter{...}`，编号样式由 `\thesisAppendixNumbering{ABC|jiaYiBing|yiErSan}` 控制。

### 6.10 致谢与成果页

- 致谢：`backmatter/acknowledgements.tex`，使用 `\chapter*{致\quad 谢}`；
- 成果页：`backmatter/publications.tex`，结构如下：

```latex
\chapter*{个人简历、在学期间发表的学术论文及研究成果}
\begin{PublicationInfo}
  \publicationSectionFirst{1. 个人简历}
  \begin{PublicationList}
    \item ……
  \end{PublicationList}

  \publicationSection{2. 在学期间发表的学术论文}
  \begin{PublicationList}
    \item ……
  \end{PublicationList}
\end{PublicationInfo}
```

---

## 7. 关于仓库中的示例论文

`main.tex` 及 `chapters/`、`abstracts/`、`appendix/` 中的内容是一篇完整的**占位示例论文**，用于演示模板能力：

- 主题：面向边缘智能的分布式图神经网络通信高效推理（DAGP 算法）；
- 第 1–5 章覆盖绪论、系统模型、算法设计、实验分析、原型系统；
- 附录 A 为定理完整证明，附录 B 为 `longtable` 超参数表与补充实验；
- 图中的实验数据、对比结果、项目编号等均为示例，**不是真实实验结论**。

使用模板写自己的论文时，建议保留 `main.tex` 的骨架与导言区设置，逐步替换各章节内容。

示例插图位于 `figures/`：

| 文件 | 用途 |
|---|---|
| `edge-arch.pdf` | DAGP 总体框架 |
| `partition.pdf` | 度感知图划分示意 |
| `conv-loss.pdf` / `conv-acc.pdf` | 收敛曲线（子图） |
| `acc-bar.pdf` | 不同数据集准确率柱状图 |
| `1-1.pdf` | 物联网分层架构（模板自带素材） |

替换插图时，保持文件名不变或同步修改 `\includegraphics{}` 即可。

---

## 8. 构建产物与清理

- 中间文件：`.tmp/`（由 `latexmkrc` 自动创建）；
- 最终文件：根目录 `main.pdf`；
- 清理：

```bash
make clean      # 或 latexmk -c main.tex && rm -rf .tmp
make cleanall   # 连 main.pdf 一起删除
```

Windows 下也可运行 `clean.bat`。

---

## 9. 常见问题（FAQ）

### Q1：报错 “Could not find file '.tmp'”

`latexmk` 在某些版本下不会自动创建输出目录。本仓库的 `latexmkrc`、`Makefile`、`pdfmake.bat` 都会先创建 `.tmp/`。若仍报错，手动执行：

```bash
mkdir .tmp
latexmk -xelatex main.tex
```

### Q2：引用显示为 `[?]` 或“文献未定义”

通常是因为只运行了一次 `xelatex`，`bibtex` 和后续交叉引用解析尚未完成。
请使用仓库自带的构建方式（`latexmkrc` 会自动多轮编译并调用 `bibtex`）：

```bash
latexmk -xelatex main.tex
# 或
make
```

不要只执行一次 `xelatex main.tex`；这样不会生成 `.bbl`，引用会显示为 `[?]`。
同时检查 `\cite{}` 中的键与 `references.bib` 是否一致。

### Q3：出现 “Citation multiply defined” 警告

这是模板中 `sloppypar` 环境与 `natbib` 的已知交互问题。`main.tex` 导言区已加入以下补丁，请勿删除：

```latex
\makeatletter
\AtEndDocument{\let\bibcite\NAT@testdef}
\makeatother
```

### Q4：正文引用带有彩色方框

`main.tex` 已通过 `\hypersetup{hidelinks}` 去掉链接边框。若自行修改导言区，请保留该设置。

### Q5：字体警告 `Font shape 'OT1/times.ttf(0)/m/n' undefined`

模板同时使用 `newtx` 与 `fontspec`，该警告不影响输出，可忽略。

### Q6：中文显示乱码

- 所有 `.tex`、`.bib` 文件应保存为 **UTF-8**；
- 必须使用 **XeLaTeX** 编译；
- 不要用默认 GBK 编码的编辑器直接保存；
- 命令行窗口显示乱码通常只是控制台代码页问题，不影响 PDF。

### Q7：目录页码、交叉引用不对

删除 `.tmp/` 后重新编译两次（`make clean && make`）。`latexmk` 通常会自动处理。

### Q8：表格/公式超出页面右边距

- 表格：缩小列宽、使用 `tabularx`，或套用 `fitwidth` 环境；
- 公式：使用 `align` 分行，或在 `\left( ... \right)` 内适当换行；
- 图片：减小 `width`（如 `0.8\textwidth`）。

### Q9：想用 pdfLaTeX 编译

不建议。模板的字体、`xeCJK` 与封面依赖 XeLaTeX；请坚持使用 XeLaTeX。

### Q10：如何修改封面字段的间距或下划线宽度

封面排版集中在 `nwnuthesis.cls` 的 `\makeCover` 中，通过 `\coverTitleWidth`、`\coverTitleAWidth` 等长度控制。一般只需改 `main.tex` 中的字段内容，无需改动文档类。

---

## 10. 写作约定（建议）

1. **一处定义、处处引用**：图、表、公式、定理、算法一律加 `\label`，正文用 `\cref`。
2. **图表标题**：图题在图下，表题在表上；标题写“是什么”，正文写“说明什么”。
3. **公式编号**：只给需要引用的公式编号；多行推导用 `align` + `\notag`。
4. **参考文献**：优先使用公开、可检索的正式出版物；中文条目加 `lang={zh}`。
5. **术语一致**：如“图神经网络（Graph Neural Network，GNN）”首次出现给全称，后文统一用缩写。
6. **占位数据**：提交前务必替换所有示例数据、项目编号与成果信息。

---

## 11. 许可与致谢

本模板基于西北师范大学学位论文排版规范整理，字体与校徽素材版权归原作者/学校所有，仅用于学位论文排版。使用中遇到问题，可先查阅本 README 与 `main.tex` 中的示例；也欢迎根据院系最新规范自行调整 `nwnuthesis.cls`。
