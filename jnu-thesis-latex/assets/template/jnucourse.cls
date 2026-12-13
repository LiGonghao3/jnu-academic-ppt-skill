%%
%% jnucourse.cls — Jinan University (暨南大学) Undergraduate Course Paper
%% Version 1.0, 2026/12/14
%%
%% Faithful LaTeX port of the official JNU Undergraduate Course Paper Word
%% template (official/暨南大学本科生课程论文模板.docx), aligned in architecture,
%% fontsets, grid spacing, and GB/T 7714-2015 bibliography with jnuthesis.cls.
%%
%% Ground truth measured directly from official/暨南大学本科生课程论文模板.docx:
%%   margins  top/bottom 2.5cm (1418 dxa), left 3cm (1701 dxa), right 2cm (1134 dxa)
%%   spacing  linePitch 326 dxa -> 32.5bp grid (Word "1.5 lines" snapped to grid)
%%   header   empty by default (optional `header` option enables running header);
%%            footer 1.75cm (992 dxa), centered Times New Roman 9bp page number
%%   fonts    all CJK 宋体 (SimSun), Latin Times New Roman; cover 36/18/15/14bp bold;
%%            paper title & 参考文献 18bp bold centered; headings 15/14bp bold; body 14bp
%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{jnucourse}[2026/12/14 v1.0 JNU Undergraduate Course Paper]

%% ============================================================================
%%  Options
%% ============================================================================

% --- fontset: store choice, apply after LoadClass ---
\def\jnu@fontset@load{\jnu@fontset@auto}

% Word declares: SimSun (宋体), SimHei (黑体), KaiTi_GB2312 (楷体_GB2312),
% Times New Roman.  "加粗" everywhere is faux-bold SimSun => AutoFakeBold.
%
% Probe macOS fonts FIRST: on a Mac, \IfFontExistsTF{SimSun} would fail through
% to a (slow, noisy) Metafont lookup once xeCJK is active.  Checking Songti SC
% first avoids that probe entirely here, while Windows/Linux still fall through.
\newcommand{\jnu@fontset@auto}{%
  \IfFontExistsTF{Songti SC}{\jnu@fontset@mac}{%
    \IfFontExistsTF{SimSun}{\jnu@fontset@windows}{%
      \IfFontExistsTF{Noto Serif CJK SC}{\jnu@fontset@noto}{\jnu@fontset@fandol}%
    }%
  }%
}

\newcommand{\jnu@fontset@windows}{%
  \setCJKmainfont{SimSun}[AutoFakeBold=2.5]%
  \setCJKsansfont{SimHei}[AutoFakeBold=1.5]%
  \setCJKmonofont{FangSong}%
  \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=1.5]%
  \IfFontExistsTF{KaiTi_GB2312}%
    {\setCJKfamilyfont{zhkai}{KaiTi_GB2312}[AutoFakeBold=2.5]}%
    {\setCJKfamilyfont{zhkai}{KaiTi}[AutoFakeBold=2.5]}%
  \setCJKfamilyfont{zhfs}{FangSong}%
}

\newcommand{\jnu@fontset@mac}{%
  \setCJKmainfont{Songti SC}[AutoFakeBold=2.5]%
  \setCJKsansfont{Heiti SC}[AutoFakeBold=1.8]%
  \setCJKmonofont{STFangsong}%
  \setCJKfamilyfont{zhsong}{Songti SC}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhhei}{Heiti SC}[AutoFakeBold=1.8]%
  \setCJKfamilyfont{zhkai}{Kaiti SC}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhfs}{STFangsong}%
}

\newcommand{\jnu@fontset@noto}{%
  \setCJKmainfont{Noto Serif CJK SC}[AutoFakeBold=2.5]%
  \setCJKsansfont{Noto Sans CJK SC}[AutoFakeBold=1.8]%
  \setCJKmonofont{Noto Sans CJK SC}%
  \setCJKfamilyfont{zhsong}{Noto Serif CJK SC}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhhei}{Noto Sans CJK SC}[AutoFakeBold=1.8]%
  \setCJKfamilyfont{zhkai}{Noto Serif CJK SC}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhfs}{Noto Serif CJK SC}%
}

\newcommand{\jnu@fontset@fandol}{%
  \setCJKmainfont{FandolSong-Regular.otf}[AutoFakeBold=2.5]%
  \setCJKsansfont{FandolHei-Regular.otf}[AutoFakeBold=1.5]%
  \setCJKmonofont{FandolFang-Regular.otf}%
  \setCJKfamilyfont{zhsong}{FandolSong-Regular.otf}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhhei}{FandolHei-Regular.otf}[AutoFakeBold=1.5]%
  \setCJKfamilyfont{zhkai}{FandolKai-Regular.otf}[AutoFakeBold=2.5]%
  \setCJKfamilyfont{zhfs}{FandolFang-Regular.otf}%
}

% Bundled fonts in fonts/ (Overleaf / cross-platform final builds)
\newcommand{\jnu@fontset@bundled}{%
  \setCJKmainfont{simsun.ttc}[AutoFakeBold=2.5,Path=fonts/]%
  \setCJKsansfont{simhei.ttf}[AutoFakeBold=1.5,Path=fonts/]%
  \setCJKmonofont{simfang.ttf}[Path=fonts/]%
  \setCJKfamilyfont{zhsong}{simsun.ttc}[AutoFakeBold=2.5,Path=fonts/]%
  \setCJKfamilyfont{zhhei}{simhei.ttf}[AutoFakeBold=1.5,Path=fonts/]%
  \setCJKfamilyfont{zhkai}{simkai.ttf}[AutoFakeBold=2.5,Path=fonts/]%
  \setCJKfamilyfont{zhfs}{simfang.ttf}[Path=fonts/]%
}

% --- running header option (off by default to match official course paper) ---
\newif\ifjnu@header
\jnu@headerfalse

\DeclareOption{fontset=auto}{\def\jnu@fontset@load{\jnu@fontset@auto}}
\DeclareOption{fontset=windows}{\def\jnu@fontset@load{\jnu@fontset@windows}}
\DeclareOption{fontset=mac}{\def\jnu@fontset@load{\jnu@fontset@mac}}
\DeclareOption{fontset=noto}{\def\jnu@fontset@load{\jnu@fontset@noto}}
\DeclareOption{fontset=ubuntu}{\def\jnu@fontset@load{\jnu@fontset@noto}}
\DeclareOption{fontset=fandol}{\def\jnu@fontset@load{\jnu@fontset@fandol}}
\DeclareOption{fontset=bundled}{\def\jnu@fontset@load{\jnu@fontset@bundled}}
\DeclareOption{header}{\jnu@headertrue}
\DeclareOption{noheader}{\jnu@headerfalse}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax

%% ============================================================================
%%  Base class
%% ============================================================================

\LoadClass[scheme=chinese,fontset=none,zihao=false,heading=true]{ctexart}

% Word measures in big points (bp).  Body: 四号 14bp on the 32.5bp grid pitch,
% matching jnuthesis.cls (Word "1.5 lines" snapped to the document grid).
\linespread{1.0}                 % neutralise ctex's default 1.3 multiplier
\renewcommand{\normalsize}{\@setfontsize\normalsize{14bp}{32.5bp}}
\normalsize

%% ============================================================================
%%  Packages
%% ============================================================================

\RequirePackage{geometry}
% Word: top/bottom 2.5cm, left 3cm, right 2cm; header 1.5cm / footer 1.75cm
% from the paper edge.
\geometry{
  a4paper,
  top=2.5cm,
  bottom=2.5cm,
  left=3cm,
  right=2cm,
  headheight=14pt,
  headsep=\dimexpr1cm-14pt\relax,  % header text sits 1.5cm from paper edge
  footskip=0.75cm,                 % footer text sits 1.75cm from paper edge
}

\RequirePackage{setspace}
\RequirePackage{fancyhdr}
\RequirePackage{graphicx}
\RequirePackage{caption}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{makecell}
\RequirePackage{booktabs}
\RequirePackage{amsmath,amssymb,bm}
\RequirePackage{mathtools}
\RequirePackage{enumitem}
\RequirePackage{titletoc}
\RequirePackage{tikz}
\RequirePackage{CJKfntef}
\RequirePackage{etoolbox}
\RequirePackage{ulem}\normalem

\RequirePackage{hyperref}
\hypersetup{
  hidelinks,
  bookmarksnumbered=true,
  bookmarksopen=true,
  pdfstartview=FitH,
  unicode=true,
  breaklinks=true,
}

\RequirePackage[
  backend=biber,
  style=gb7714-2015,
  sorting=none,
  gbpub=false,
  gbnamefmt=lowercase,
]{biblatex}

%% ============================================================================
%%  Fonts
%% ============================================================================

\jnu@fontset@load
\IfFontExistsTF{Times New Roman}%
  {\setmainfont{Times New Roman}}%
  {\setmainfont{TeX Gyre Termes}}

\newcommand{\songti}{\CJKfamily{zhsong}}
\newcommand{\heiti}{\CJKfamily{zhhei}}
\newcommand{\kaishu}{\CJKfamily{zhkai}}
\newcommand{\fangsong}{\CJKfamily{zhfs}}

% Enclosed alphanumerics (①②③ … U+2460–U+24FF) live in the CJK fonts, not in
% Times New Roman; route them through the CJK font so they render (e.g. 布氏硬度①).
\xeCJKDeclareCharClass{CJK}{"2460 -> "24FF}

%% ============================================================================
%%  Typography sizes (aligned with jnuthesis.cls)
%% ============================================================================

% Body text: SimSun 14bp (四号) on the 32.5bp grid pitch.
\newcommand{\jnu@body}{\fontsize{14bp}{32.5bp}\selectfont}
% Paper title (论文题目 / Abstract title / 目录): 18bp (小二).
\newcommand{\jnu@pagetitle}{\fontsize{18bp}{32.5bp}\selectfont}
% Level-1 heading (\section): 15bp (小三).  Subsections: 14bp (四号).
\newcommand{\jnu@secsize}{\fontsize{15bp}{32.5bp}\selectfont}
\newcommand{\jnu@subsecsize}{\fontsize{14bp}{32.5bp}\selectfont}
% Captions: 10.5bp (五号).
\newcommand{\jnu@captionsize}{\fontsize{10.5bp}{15bp}\selectfont}
% Header / Footer: 9bp (小五).
\newcommand{\jnu@headersize}{\fontsize{9bp}{10.8bp}\selectfont}
% Cover main title (暨 南 大 学 / 本科生课程论文): SimSun 36bp (小初, sz=72).
\newcommand{\jnu@coversize}{\fontsize{36bp}{50bp}\selectfont}
% Cover title field (论文题目：): SimSun 18bp (小二, sz=36).
\newcommand{\jnu@covertitlesize}{\fontsize{18bp}{28bp}\selectfont}
% Cover metadata fields (学院～指导教师): SimSun 15bp (小三, sz=30).
\newcommand{\jnu@fieldsize}{\fontsize{15bp}{24bp}\selectfont}
% Cover date (年 月 日): SimSun 14bp (四号, sz=28).
\newcommand{\jnu@datesize}{\fontsize{14bp}{22bp}\selectfont}

\AtBeginDocument{\jnu@body\songti\frenchspacing}

% Displayed equations sit on the airy Word grid; keep moderate skips.
\AtBeginDocument{%
  \setlength{\abovedisplayskip}{9pt plus 2pt minus 2pt}%
  \setlength{\belowdisplayskip}{9pt plus 2pt minus 2pt}%
  \setlength{\abovedisplayshortskip}{6pt plus 1pt minus 1pt}%
  \setlength{\belowdisplayshortskip}{6pt plus 1pt minus 1pt}%
}

%% ============================================================================
%%  Paragraph layout
%% ============================================================================

\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0pt}

\setlist{nosep}
\setlist[enumerate,1]{label={（\arabic*）},left=2\ccwd,labelsep=0.25\ccwd}
\setlist[itemize]{left=2\ccwd,labelsep=0.5\ccwd}

%% ============================================================================
%%  Page styles
%% ============================================================================

% Main matter: centered Times New Roman 9bp page number; header disabled by
% default (matching official course paper), enabled when `header` option is set.
\fancypagestyle{jnu-main}{%
  \fancyhf{}%
  \ifjnu@header
    \fancyhead[C]{\jnu@headersize\songti \@runhead}%
    \renewcommand{\headrulewidth}{0.75pt}%
  \else
    \renewcommand{\headrulewidth}{0pt}%
  \fi
  \fancyfoot[C]{\fontsize{9bp}{10.8bp}\selectfont\thepage}%
  \renewcommand{\footrulewidth}{0pt}%
}

% Optional front matter style (e.g., if the user adds a standalone TOC page).
\fancypagestyle{jnu-front}{%
  \fancyhf{}%
  \ifjnu@header
    \fancyhead[C]{\jnu@headersize\songti 暨南大学本科生课程论文}%
    \renewcommand{\headrulewidth}{0.75pt}%
  \else
    \renewcommand{\headrulewidth}{0pt}%
  \fi
  \renewcommand{\footrulewidth}{0pt}%
}

% Cover: completely empty (no header, no page number).
\fancypagestyle{jnu-empty}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

\pagestyle{jnu-main}

%% ============================================================================
%%  Headings (SimSun bold: section 15bp, subsection/subsubsection 14bp, left)
%% ============================================================================

\setcounter{secnumdepth}{3}

\ctexset{
  section = {
    name = {,},
    number = \arabic{section},
    format = \jnu@secsize\songti\bfseries\raggedright,
    aftername = \enspace,
    beforeskip = 6pt,
    afterskip = 6pt,
    indent = 0pt,
  },
  subsection = {
    name = {,},
    number = \arabic{section}.\arabic{subsection},
    format = \jnu@subsecsize\songti\bfseries\raggedright,
    aftername = \enspace,
    beforeskip = 6pt,
    afterskip = 6pt,
    indent = 0pt,
  },
  subsubsection = {
    name = {,},
    number = \arabic{section}.\arabic{subsection}.\arabic{subsubsection},
    format = \jnu@subsecsize\songti\bfseries\raggedright,
    aftername = \enspace,
    beforeskip = 6pt,
    afterskip = 6pt,
    indent = 0pt,
  },
}

% Special unnumbered sections: 参考文献 is centered 18bp (sz=36) bold SimSun
% per official .docx; left-aligned sections use 15bp bold SimSun.
\newcommand{\jnucentersection}[1]{%
  \par\vspace{\baselineskip}%
  \phantomsection
  \addcontentsline{toc}{section}{#1}%
  {\parindent=0pt\centering\jnu@pagetitle\songti\bfseries #1\par}%
  \nobreak\vspace{6pt}%
}
\newcommand{\jnuleftsection}[1]{%
  \par\vspace{\baselineskip}%
  \phantomsection
  \addcontentsline{toc}{section}{#1}%
  {\parindent=0pt\raggedright\jnu@secsize\songti\bfseries #1\par}%
  \nobreak\vspace{6pt}%
}

%% ============================================================================
%%  Optional Table of Contents (目 录)
%% ============================================================================

\setcounter{tocdepth}{3}

\titlecontents{section}
  [0pt]
  {\addvspace{2pt}\fontsize{14bp}{24bp}\selectfont\songti\bfseries}
  {\contentspush{\thecontentslabel\enspace}}
  {}
  {\titlerule*[4pt]{.}\contentspage}

\titlecontents{subsection}
  [10.5bp]
  {\fontsize{12bp}{19bp}\selectfont\songti}
  {\contentspush{\thecontentslabel\enspace}}
  {}
  {\titlerule*[4pt]{.}\contentspage}

\titlecontents{subsubsection}
  [21bp]
  {\fontsize{10.5bp}{16.5bp}\selectfont\songti}
  {\contentspush{\thecontentslabel\enspace}}
  {}
  {\titlerule*[4pt]{.}\contentspage}

\renewcommand{\tableofcontents}{%
  \clearpage
  \thispagestyle{jnu-front}%
  \begin{center}
    {\jnu@pagetitle\songti\bfseries 目\hspace{2\ccwd}录}
  \end{center}
  \vspace{6pt}%
  \@starttoc{toc}%
  \clearpage
}

%% ============================================================================
%%  Captions / floats / equations
%% ============================================================================

\DeclareCaptionFont{jnucaption}{\jnu@captionsize\songti}
\captionsetup{
  font=jnucaption,
  labelfont=jnucaption,
  labelsep=space,
  justification=centering,
  format=plain,
  skip=6pt,
}

% Number figures, tables, and equations within top-level \section (表 1-1,
% 图 1-1, （式 1-1）).  If a short course paper has no numbered \section yet,
% fall back cleanly to 1, 2, 3 instead of 0-1.
\counterwithin{figure}{section}
\counterwithin{table}{section}
\counterwithin{equation}{section}
\renewcommand{\thefigure}{\ifnum\value{section}>0 \thesection-\fi\arabic{figure}}
\renewcommand{\thetable}{\ifnum\value{section}>0 \thesection-\fi\arabic{table}}
\renewcommand{\theequation}{\ifnum\value{section}>0 \thesection-\fi\arabic{equation}}

% Official JNU equation tag: （式 1-1） at the right margin.
\newtagform{jnu}{（式\,}{）}
\usetagform{jnu}

\ctexset{
  figurename = {图},
  tablename = {表},
}

% Table cell font: 12bp/18bp Songti (crisp, balanced line height in multi-line headers).
\newcommand{\jnutablecell}{\fontsize{12bp}{18bp}\selectfont\songti}

%% ============================================================================
%%  Metadata (aligned with jnuthesis.cls + \kecheng for 课程名称)
%% ============================================================================

\newcommand{\biaoti}[1]{\gdef\@biaoti{#1}\gdef\@runhead{#1}}
\newcommand{\entitle}[1]{\gdef\@entitle{#1}}
\newcommand{\xueyuan}[1]{\gdef\@xueyuan{#1}}
\newcommand{\zhuanye}[1]{\gdef\@zhuanye{#1}}
\newcommand{\kecheng}[1]{\gdef\@kecheng{#1}}
\newcommand{\xingming}[1]{\gdef\@xingming{#1}}
\newcommand{\xuehao}[1]{\gdef\@xuehao{#1}}
\newcommand{\daoshi}[1]{\gdef\@daoshi{#1}}

\newcommand{\paperyear}[1]{\gdef\@paperyear{#1}}
\newcommand{\papermonth}[1]{\gdef\@papermonth{#1}}
\newcommand{\paperday}[1]{\gdef\@paperday{#1}}
\newcommand{\paperdate}[3]{\paperyear{#1}\papermonth{#2}\paperday{#3}}

% Compatibility aliases with jnuthesis.cls
\newcommand{\thesisyear}[1]{\paperyear{#1}}
\newcommand{\thesismonth}[1]{\papermonth{#1}}
\newcommand{\thesisday}[1]{\paperday{#1}}
\newcommand{\thesisdate}[3]{\paperdate{#1}{#2}{#3}}

\gdef\@biaoti{【论文题目】}                % 标题占位符（与官方课程论文模板一致）
\gdef\@runhead{暨南大学本科生课程论文}     % 可选页眉默认文字
\gdef\@entitle{[Paper English Title]}      % 可选英文摘要标题占位符
\xueyuan{}\zhuanye{}\kecheng{}\xingming{}\xuehao{}\daoshi{}
\paperyear{}\papermonth{}\paperday{}

%% ============================================================================
%%  Cover (本科生课程论文封面, calibrated to official .docx XML)
%% ============================================================================

% Official .docx cover layout:
%   - 暨 南 大 学 / 本科生课程论文: centered, SimSun 36bp (小初) bold
%   - 论文题目： + underline: SimSun 18bp (小二) bold, indented ~2 chars (centered block)
%   - 6 metadata fields: SimSun 15bp (小三) bold, indented ~4 chars (centered block)
%   - 年 月 日: centered, SimSun 14bp (四号) bold
\newlength{\jnu@titleblockwidth}
\setlength{\jnu@titleblockwidth}{14.2cm}
\newlength{\jnu@fieldblockwidth}
\setlength{\jnu@fieldblockwidth}{12.0cm}
\newlength{\jnu@labelwidth}
\newlength{\jnu@ulinewidth}
\newlength{\jnu@contentwidth}

\newcommand{\jnu@covertitle}[1]{%
  \par\noindent
  \makebox[\linewidth][c]{%
    \settowidth{\jnu@labelwidth}{\jnu@covertitlesize\songti\bfseries 论文题目：}%
    \setlength{\jnu@ulinewidth}{\dimexpr\jnu@titleblockwidth-\jnu@labelwidth\relax}%
    \settowidth{\jnu@contentwidth}{\jnu@covertitlesize\songti #1}%
    {\jnu@covertitlesize\songti\bfseries 论文题目：}%
    \ifdim\jnu@contentwidth>\jnu@ulinewidth
      \parbox[t]{\jnu@ulinewidth}{\jnu@covertitlesize\songti\centering\CJKunderline{#1}}%
    \else
      {\jnu@covertitlesize\songti\uline{\makebox[\jnu@ulinewidth][c]{#1\strut}}}%
    \fi
  }\par
}

\newcommand{\jnu@coverfield}[2]{%
  \par\noindent
  \makebox[\linewidth][c]{%
    \settowidth{\jnu@labelwidth}{\jnu@fieldsize\songti\bfseries\makebox[4\ccwd][s]{#1}：}%
    \setlength{\jnu@ulinewidth}{\dimexpr\jnu@fieldblockwidth-\jnu@labelwidth\relax}%
    \settowidth{\jnu@contentwidth}{\jnu@fieldsize\songti #2}%
    {\jnu@fieldsize\songti\bfseries\makebox[4\ccwd][s]{#1}：}%
    \ifdim\jnu@contentwidth>\jnu@ulinewidth
      \parbox[t]{\jnu@ulinewidth}{\jnu@fieldsize\songti\centering\CJKunderline{#2}}%
    \else
      {\jnu@fieldsize\songti\uline{\makebox[\jnu@ulinewidth][c]{#2\strut}}}%
    \fi
  }\par
}

\newcommand{\jnu@rendercover}{%
  \clearpage
  \thispagestyle{jnu-empty}%
  \begingroup
    \xeCJKsetup{PunctStyle=plain}%
    \setlength{\parindent}{0pt}%
    \hbadness=10000
    \jnu@fieldsize
    \setstretch{1.0}%
    \centering
    \vspace*{12mm}
    % 1. University name & document type (centered 36bp bold SimSun, sz=72)
    {\jnu@coversize\songti\bfseries 暨\hspace{0.5\ccwd}南\hspace{0.5\ccwd}大\hspace{0.5\ccwd}学\par}
    \vspace{5mm}
    {\jnu@coversize\songti\bfseries 本科生课程论文\par}
    \vspace{26mm}
    % 2. Paper title row (18bp bold SimSun, sz=36)
    {\jnu@covertitlesize\jnu@covertitle{\jnu@cover@biaoti}}%
    \vspace{18mm}
    % 3. Metadata fields (15bp bold SimSun, sz=30, centered block)
    \jnu@coverfield{学院}{\jnu@cover@xueyuan}\vspace{3.5mm}
    \jnu@coverfield{专业}{\jnu@cover@zhuanye}\vspace{3.5mm}
    \jnu@coverfield{课程名称}{\jnu@cover@kecheng}\vspace{3.5mm}
    \jnu@coverfield{学生姓名}{\jnu@cover@xingming}\vspace{3.5mm}
    \jnu@coverfield{学号}{\jnu@cover@xuehao}\vspace{3.5mm}
    \jnu@coverfield{指导教师}{\jnu@cover@daoshi}%
    \vspace{26mm}
    % 4. Date line (centered 14bp bold SimSun, sz=28)
    {\jnu@datesize\songti\bfseries
      \ifx\jnu@cover@year\@empty
        年\hspace{2\ccwd}月\hspace{2\ccwd}日%
      \else
        {\mdseries\jnu@cover@year}\hspace{0.4\ccwd}年%
        \hspace{1.2\ccwd}{\mdseries\jnu@cover@month}\hspace{0.4\ccwd}月%
        \hspace{1.2\ccwd}{\mdseries\jnu@cover@day}\hspace{0.4\ccwd}日%
      \fi
      \par}
  \endgroup
  \clearpage
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{jnu-main}%
}

\newcommand{\makecover}{%
  \begingroup
    \let\jnu@cover@biaoti\@biaoti
    \let\jnu@cover@xueyuan\@xueyuan
    \let\jnu@cover@zhuanye\@zhuanye
    \let\jnu@cover@kecheng\@kecheng
    \let\jnu@cover@xingming\@xingming
    \let\jnu@cover@xuehao\@xuehao
    \let\jnu@cover@daoshi\@daoshi
    \let\jnu@cover@year\@paperyear
    \let\jnu@cover@month\@papermonth
    \let\jnu@cover@day\@paperday
    \jnu@rendercover
  \endgroup
}

\newcommand{\makeblankcover}{%
  \begingroup
    \def\jnu@cover@biaoti{}\def\jnu@cover@xueyuan{}\def\jnu@cover@zhuanye{}%
    \def\jnu@cover@kecheng{}\def\jnu@cover@xingming{}\def\jnu@cover@xuehao{}%
    \def\jnu@cover@daoshi{}\def\jnu@cover@year{}\def\jnu@cover@month{}%
    \def\jnu@cover@day{}%
    \jnu@rendercover
  \endgroup
}

%% ============================================================================
%%  Title & Abstracts (flows seamlessly into body on Page 2)
%% ============================================================================

% 中文摘要区: prints paper title (18bp bold centered), then [摘要] + 2-char
% indented body + \zhaiyao{[关键词]} (2-char indented), matching official .docx.
% Does NOT force \clearpage at end so the body continues on the same page.
\newenvironment{zhabstract}{%
  {\parindent=0pt\centering\jnu@pagetitle\songti\bfseries \@biaoti\par}%
  \vspace{10pt}%
  \jnu@body\songti
  {\fontsize{14bp}{22bp}\selectfont\noindent{\songti\bfseries [摘要]}\par}%
  \vspace{2pt}%
  \setlength{\parindent}{2\ccwd}%
  \indent\ignorespaces
}{%
  \par\vspace{0.7\baselineskip}%
}

\newcommand{\zhaiyao}[1]{%
  \par\vspace{0.5\baselineskip}%
  {\fontsize{14bp}{22bp}\selectfont\noindent{\songti\bfseries [关键词]}\par}%
  \vspace{2pt}%
  \indent #1\par
}

% Optional English abstract (for courses requiring bilingual abstracts).
\newenvironment{enabstract}{%
  \par\vspace{0.5\baselineskip}%
  \begin{center}
    {\jnu@pagetitle\bfseries \@entitle}
  \end{center}
  \vspace{6pt}%
  \jnu@body
  \noindent{\bfseries Abstract:}\par
  \setlength{\parindent}{0pt}%
}{%
  \par\vspace{0.5\baselineskip}%
}

\newcommand{\enkeywords}[1]{%
  \par\vspace{0.4\baselineskip}%
  \noindent{\bfseries Keywords:}\par
  \noindent #1\par
}

%% ============================================================================
%%  Main matter helper (optional, for parity with jnuthesis.cls if TOC is used)
%% ============================================================================

\newcommand{\jnumainmatter}{%
  \clearpage
  \pagenumbering{arabic}%
  \setcounter{page}{1}%
  \pagestyle{jnu-main}%
}

%% ============================================================================
%%  Bibliography (GB/T 7714-2015, aligned with jnuthesis.cls)
%% ============================================================================

% 按《撰写规范》：参考文献标注采用顺序编码制，标注符号为“[ ]”、
% 作为上标、在标点符号前使用，连续多篇压缩为“[5-6]”。
\DeclareCiteCommand{\supercite}[\mkbibsuperscript]
  {\usebibmacro{cite:init}\bibopenbracket}
  {\usebibmacro{citeindex}\usebibmacro{cite:comp}}
  {}
  {\usebibmacro{cite:dump}\bibclosebracket}

\providecommand{\upcite}[1]{\supercite{#1}}
\defbibheading{jnubib}[参考文献]{%
  \jnucentersection{#1}%
}

%% ============================================================================
%%  Optional Appendix (附录A, 附录B …)
%% ============================================================================

\newcommand{\jnuappendix}{%
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \gdef\thesection{\Alph{section}}%
  \ctexset{
    section/name = {附录,},
    section/number = \Alph{section},
    section/aftername = \enspace,
    subsection/number = \Alph{section}.\arabic{subsection},
    subsubsection/number = \Alph{section}.\arabic{subsection}.\arabic{subsubsection},
  }%
}

%% ============================================================================
%%  Math utilities (aligned with jnuthesis.cls)
%% ============================================================================

\DeclareMathOperator{\Cov}{Cov}
\DeclareMathOperator{\Var}{Var}
\newcommand{\diff}{\mathop{}\!\mathrm{d}}
\newcommand{\e}{\mathrm{e}}
\newcommand{\im}{\mathrm{i}}
\def\T{\mathrm{T}\kern-.5pt}

%% ============================================================================
%%  Local config
%% ============================================================================

\InputIfFileExists{jnucourse.cfg}{\typeout{Loading jnucourse.cfg}}{}

\endinput
