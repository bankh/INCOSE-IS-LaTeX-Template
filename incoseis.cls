%% incoseis.cls
%% Based on the INCOSE International Symposium LaTeX/Overleaf template
%% (INCOSE-IS_Overleaf_US-Letter_2027.zip, incose.org/templates-and-permissions/).
%% Changes (BibTeX references with biblatex-apa, heading and table spacing):
%% Copyright (c) 2026 Hasan Sinan Bank
%% Colorado State University, Fort Collins, CO, USA
%% Contact: sinan.bank@colostate.edu
%%
%% This modified version is not maintained or endorsed by INCOSE. Check your
%% PDF against the official template and author instructions before you submit.
%%
%% Engine: XeLaTeX or LuaLaTeX (fontspec).
%% Fonts: Georgia (body) and Aptos (headings, captions, footer), loaded from
%%   fonts/ as Georgia.ttf, Georgia-Bold.ttf, Georgia-Italic.ttf,
%%   Georgia-BoldItalic.ttf, Aptos.ttf, Aptos-Bold.ttf, Aptos-Italic.ttf,
%%   Aptos-BoldItalic.ttf, Aptos-SemiBold.ttf, Aptos-ExtraBold.ttf.
%%   Without them the class falls back to Latin Modern and TeX Gyre Heros.
%% References: APA 7 with biblatex-apa and biber.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{incoseis}[2026/12/04 v1.1 INCOSE International Symposium template, modified]

%% ---- base class: 11pt article, US letter -----------------------------
\LoadClassWithOptions{article}

\RequirePackage{ifxetex,ifluatex}
\newif\ifxetexorluatex
\ifxetex\xetexorluatextrue\fi
\ifluatex\xetexorluatextrue\fi
\ifxetexorluatex\else
  \ClassError{incoseis}{This template requires XeLaTeX or LuaLaTeX (needed for
  fontspec).\MessageBreak On Overleaf: Menu > Compiler > XeLaTeX}{Switch compiler to XeLaTeX or LuaLaTeX.}
\fi

%% ---- page geometry: Letter, 1in margins all around --------------------
\RequirePackage[letterpaper,margin=1in,headheight=0pt,headsep=0pt,footskip=0.5in]{geometry}

%% ---- fonts --------------------------------------------------------------
\RequirePackage{fontspec}

\newcommand{\incoseAddOptionalShapes}[2]{%
  \IfFileExists{fonts/#2-Bold.ttf}{%
    \g@addto@macro\incoseFontOptsTarget{,BoldFont=#2-Bold}%
  }{\ClassWarning{incoseis}{fonts/#2-Bold.ttf not found -- #1 will fake bold.}}%
  \IfFileExists{fonts/#2-Italic.ttf}{%
    \g@addto@macro\incoseFontOptsTarget{,ItalicFont=#2-Italic}%
  }{\ClassWarning{incoseis}{fonts/#2-Italic.ttf not found -- #1 will fake italic.}}%
  \IfFileExists{fonts/#2-BoldItalic.ttf}{%
    \g@addto@macro\incoseFontOptsTarget{,BoldItalicFont=#2-BoldItalic}%
  }{\ClassWarning{incoseis}{fonts/#2-BoldItalic.ttf not found -- #1 will fake bold italic.}}%
}

\IfFileExists{fonts/Georgia-Regular.ttf}{%
  \def\incoseFontOptsTarget{Path=fonts/,Extension=.ttf,UprightFont=Georgia-Regular}%
  \incoseAddOptionalShapes{Georgia}{Georgia-Regular}%
  \setmainfont{Georgia}[\incoseFontOptsTarget]%
}{\IfFileExists{fonts/Georgia.ttf}{%
  \def\incoseFontOptsTarget{Path=fonts/,Extension=.ttf,UprightFont=Georgia}%
  \incoseAddOptionalShapes{Georgia}{Georgia}%
  \setmainfont{Georgia}[\incoseFontOptsTarget]%
}{%
  \ClassWarning{incoseis}{Could not find fonts/Georgia-Regular.ttf or
    fonts/Georgia.ttf -- body text will fall back to a default serif
    font. Add your Georgia .ttf files to the fonts/ folder.}%
}}

% \texttt and \verb use the body font, as in the Word template.
\renewcommand{\ttdefault}{\rmdefault}

\IfFileExists{fonts/Aptos-Regular.ttf}{%
  \def\incoseFontOptsTarget{Path=fonts/,Extension=.ttf,UprightFont=Aptos-Regular}%
  \incoseAddOptionalShapes{Aptos}{Aptos-Regular}%
  \newfontfamily\headingfont{Aptos}[\incoseFontOptsTarget]%
}{\IfFileExists{fonts/Aptos.ttf}{%
  \def\incoseFontOptsTarget{Path=fonts/,Extension=.ttf,UprightFont=Aptos}%
  \incoseAddOptionalShapes{Aptos}{Aptos}%
  \newfontfamily\headingfont{Aptos}[\incoseFontOptsTarget]%
}{%
  \ClassWarning{incoseis}{Could not find fonts/Aptos-Regular.ttf or
    fonts/Aptos.ttf -- headings/footer/captions will fall back to a
    default sans font. Add your Aptos .ttf files to the fonts/ folder.}%
  \newfontfamily\headingfont{TeX Gyre Heros}%
}}

\IfFileExists{fonts/Aptos-SemiBold.ttf}{%
  \newfontfamily\headingfontsemibold{Aptos SemiBold}[
    Path = fonts/, Extension = .ttf, UprightFont = Aptos-SemiBold
  ]%
}{%
  \ClassWarning{incoseis}{Could not find fonts/Aptos-SemiBold.ttf --
    Heading 2 will fall back to Aptos Regular. Add
    fonts/Aptos-SemiBold.ttf for the correct weight.}%
  \let\headingfontsemibold\headingfont
}

\IfFileExists{fonts/Aptos-ExtraBold.ttf}{%
  \newfontfamily\headingfontextrabold{Aptos ExtraBold}[
    Path = fonts/, Extension = .ttf, UprightFont = Aptos-ExtraBold
  ]%
}{%
  \ClassWarning{incoseis}{Could not find fonts/Aptos-ExtraBold.ttf --
    Heading 1 will fall back to bold \headingfont. Add
    fonts/Aptos-ExtraBold.ttf for the correct weight.}%
  \newcommand{\headingfontextrabold}{\headingfont\bfseries}%
}

%% ---- 1.5 line spacing, full justification (LaTeX default) --------------
% Word's "1.5 lines" for 11 pt text is a fixed 16.5 pt leading.
\RequirePackage{setspace}
\renewcommand{\normalsize}{\fontsize{11}{16.5}\selectfont}
\normalsize

% Math sizes for 11 pt text (script 8 pt, scriptscript 6 pt).
\DeclareMathSizes{11}{11}{8}{6}

\setlength{\parindent}{0pt}
\setlength{\parskip}{10pt plus 2pt minus 2pt}

\RequirePackage{ragged2e}
\RequirePackage{graphicx}

%% ---- INCOSE brand color -------------------------------------------------
\RequirePackage{xcolor}
\definecolor{incoseblue}{HTML}{13498B}

%% ---- headings -------------------------------------------------------
\RequirePackage{needspace}
\setcounter{secnumdepth}{0}

% Headings set their own space before and after, as Word does, and cancel
% the \parskip of the paragraph that follows them.
\newcommand{\heading}[1]{%
  \FloatBarrier
  \par
  \begingroup
  \setlength{\parskip}{0pt}%
  \Needspace{4\baselineskip}%
  \vspace{9.6pt}\nobreak
  {\color{incoseblue}\rule{\linewidth}{0.5pt}}\par
  \vspace{12pt}%
  {\headingfontextrabold\fontsize{18}{22}\selectfont\color{incoseblue}%
   \MakeUppercase{#1}\par}%
  \vspace{9.6pt}\nobreak
  \endgroup
  \vspace*{-\parskip}%
}
\renewcommand{\section}[1]{\heading{#1}}

\newcommand{\headingtwo}[1]{%
  \par
  \begingroup
  \setlength{\parskip}{0pt}%
  \Needspace{3\baselineskip}%
  \vspace{12pt}\nobreak
  {\headingfontsemibold\fontsize{16}{19}\selectfont\color{incoseblue}#1\par}%
  \vspace{12pt}\nobreak
  \endgroup
  \vspace*{-\parskip}%
}
\renewcommand{\subsection}[1]{\headingtwo{#1}}

\newcommand{\headingthree}[1]{%
  \par
  \begingroup
  \setlength{\parskip}{0pt}%
  \Needspace{2\baselineskip}%
  \vspace{8pt}\nobreak
  {\headingfont\fontsize{14}{17}\selectfont\color{incoseblue}#1\par}%
  \vspace{8pt}\nobreak
  \endgroup
  \vspace*{-\parskip}%
}
\renewcommand{\subsubsection}[1]{\headingthree{#1}}

%% ---- footer --------------------------------------------------------
\RequirePackage{fancyhdr}
\newcommand{\incoseShortTitleText}{[TITLE]}
\newcommand{\shorttitle}[1]{\renewcommand{\incoseShortTitleText}{#1}}

% Footer: rule above, short title left, page number right.
\setlength{\footskip}{0.55in}
\renewcommand{\footrule}{\vskip 4pt{\color{incoseblue}\hrule height\footrulewidth width\linewidth}\vskip-\footrulewidth}
\newlength{\incosefootinset}
\setlength{\incosefootinset}{3pt}

\fancypagestyle{incosefoot}{%
  \fancyhf{}%
  \fancyfoot[L]{\hspace{\incosefootinset}\headingfont\fontsize{10}{12}\selectfont\incoseShortTitleText}%
  \fancyfoot[R]{\headingfont\fontsize{10}{12}\selectfont\thepage\hspace{\incosefootinset}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0.75pt}%
  \renewcommand{\footruleskip}{0.55\normalbaselineskip}%
}
\pagestyle{incosefoot}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[L]{\hspace{\incosefootinset}\headingfont\fontsize{10}{12}\selectfont\incoseShortTitleText}%
  \fancyfoot[R]{\headingfont\fontsize{10}{12}\selectfont\thepage\hspace{\incosefootinset}}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0.75pt}%
  \renewcommand{\footruleskip}{0.55\normalbaselineskip}%
}

%% ---- captions --------------------------------------------------------
\RequirePackage{caption}
\DeclareCaptionFont{incosecapfont}{\headingfont\fontsize{11}{13}\selectfont}
\captionsetup[figure]{
  labelsep=period,
  font=incosecapfont,
  labelfont=bf,
  textfont=bf,
  justification=centering,
  position=below,
  skip=8pt
}
\captionsetup[table]{
  labelsep=period,
  font=incosecapfont,
  labelfont=bf,
  textfont=bf,
  justification=centering,
  position=below,
  skip=8pt
}

%% ---- floats -------------------------------------------------------------
% Figures and tables stay in source order (flafter, placeins); [H] places
% one exactly where it is written (float).
\RequirePackage{flafter}
\RequirePackage{placeins}
\RequirePackage{float}

%% ---- tables ------------------------------------------------------------
\RequirePackage{colortbl}
\RequirePackage{array}
\definecolor{incosetablehead}{gray}{0.82}
\newcommand{\tablehead}[1]{{\headingfont\bfseries #1}}
\setlength{\tabcolsep}{7.2pt}
\newcolumntype{C}[1]{>{\centering\arraybackslash\linespread{1}\selectfont\vspace{7.2pt}}m{#1}<{\vspace{7.2pt}}}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash\linespread{1}\selectfont\vspace{7.2pt}}m{#1}<{\vspace{7.2pt}}}

%% ---- equations ----------------------------------------------------
% incoseequation: equation centered, its number "(n)" centered on the line
% below. Reference it with \incoseeqref{label}.
\RequirePackage{amsmath}
\newcounter{incoseeqn}
\renewcommand{\theincoseeqn}{\arabic{incoseeqn}}
\newcommand{\incoseeqref}[1]{(\ref{#1})}
\newenvironment{incoseequation}{%
  \FloatBarrier
  \refstepcounter{incoseeqn}%
  \par\addvspace{\baselineskip}%
  \centering
}{%
  \par
  \vspace{2pt}
  {\centering(\theincoseeqn)\par}%
  \addvspace{\baselineskip}\par
}

%% ---- citations (APA 7 via biblatex-apa + biber) --------------------
% \addbibresource{references.bib} in the preamble; \textcite{key} gives
% Author (Year), \parencite{key} gives (Author, Year); \printincosereferences
% prints the list. Build: xelatex, biber, xelatex, xelatex.
\RequirePackage{csquotes}
\RequirePackage[style=apa,backend=biber,language=american]{biblatex}
% @inproceedings prints as "In *Proceedings title* (pp. x-y). Publisher.",
% as in the INCOSE example, also without editors.
\DeclareSourcemap{\maps[datatype=bibtex]{\map{%
  \step[typesource=inproceedings, typetarget=incollection]}}}
% Software: entrysubtype = {Computer software} prints "[Computer software]".

%% ---- hyperlinks ---------------------------------------------------
\RequirePackage{xurl}
\RequirePackage[hidelinks,breaklinks]{hyperref}
\hypersetup{colorlinks=true, urlcolor=incoseblue, linkcolor=incoseblue, citecolor=black}
\urlstyle{same}
\renewcommand{\UrlFont}{\normalfont}

%% ---- References ----------------------------------------------------
\newenvironment{incosereferences}{%
  \clearpage
  \heading{References}%
  \begingroup
  \setlength{\parindent}{0pt}%
  \list{}{\leftmargin=0.5in\relax \itemindent=-0.5in\relax \itemsep=10pt\relax \parsep=0pt\relax \topsep=0pt\relax}%
}{%
  \endlist
  \endgroup
}
\newcommand{\refitem}{\item}

% References from the .bib file(s): new page, heading, 0.5in hanging indent,
% only cited works, sorted per APA. incosereferences above is the manual form.
\newcommand{\printincosereferences}[1][]{%
  \clearpage
  \heading{References}%
  \begingroup
  \setlength{\bibhang}{0.5in}%
  \setlength{\bibitemsep}{10pt}%
  \setlength{\bibparsep}{0pt}%
  \printbibliography[heading=none,#1]%
  \endgroup
}

%% ---- Biography ------------------------------------------------------
% \biography[photo][photo height]{name}{bio text}
% Photo and height are optional (default: gray placeholder, 1in tall); the
% name and text are centered vertically on the photo.
\RequirePackage{tikz}
\RequirePackage{xparse}
\newlength{\incosebiotextwidth}
\newcommand{\incoseAvatarPlaceholder}[1][1in]{%
  \begin{tikzpicture}
    \def\s{#1}
    \fill[gray!25] (0,0) rectangle (\s,\s);
    \clip (0,0) rectangle (\s,\s);
    \fill[gray!55] (0.5\s,0.62\s) circle (0.22\s);
    \fill[gray!55] (0.5\s,-0.05\s) circle (0.34\s);
  \end{tikzpicture}%
}
\NewDocumentCommand{\biography}{O{\incoseAvatarPlaceholder} O{1in} m m}{%
  \par\needspace{3\baselineskip}\noindent
  \setlength{\incosebiotextwidth}{\dimexpr\linewidth-1in-0.25in\relax}%
  \begin{tikzpicture}[baseline={(0,0)}, remember picture]
    \node[anchor=north west, inner sep=0pt] (incosebiophoto) at (0,0) {#1};
    \node[anchor=west, inner sep=0pt, text width=\incosebiotextwidth,
          align=left] (incosebiotext) at ({1.25in},{-0.5*(#2)}) {%
      \headingfont\fontsize{14}{17}\selectfont\color{incoseblue}#3\\[6pt]
      \normalfont\normalcolor\fontsize{11}{16.5}\selectfont#4%
    };
  \end{tikzpicture}%
  \par\vspace{14pt}
}

%% ---- highlighted / callout text ----------------------------------
% Italic body text, justified, indented 0.5in on both sides.
\RequirePackage{changepage}
\newenvironment{incosehighlight}{%
  \begin{adjustwidth}{0.5in}{0.5in}\normalfont\rmfamily\normalsize\itshape\justifying
}{%
  \end{adjustwidth}
}

\endinput