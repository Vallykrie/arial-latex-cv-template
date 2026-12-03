% arialcv.cls -- a compact, reusable, ATS-friendly CV class
% Copyright (c) 2026 Pande Kadek Nathan Prabhaswara
% Licensed under the MIT License.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{arialcv}[2026/12/03 v1.0.1 Arial CV class]

\LoadClass[10pt,a4paper]{article}

\RequirePackage[a4paper,top=13mm,bottom=13mm,left=14mm,right=14mm]{geometry}
\RequirePackage{fontspec}
\RequirePackage{enumitem}
\RequirePackage{tabularx}
\RequirePackage{titlesec}
\RequirePackage{xcolor}
\RequirePackage[hidelinks,unicode]{hyperref}
\RequirePackage{microtype}

\IfFontExistsTF{Arial}{
  \setmainfont{Arial}
}{
  \ClassError{arialcv}{Arial is not installed}{Install a licensed copy of Arial and compile again with XeLaTeX.}
}

\definecolor{cvtext}{HTML}{111111}
\definecolor{cvrule}{HTML}{333333}
\color{cvtext}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlength{\tabcolsep}{0pt}
\urlstyle{same}

\titleformat{\section}
  {\bfseries\fontsize{14}{16}\selectfont}
  {}{0pt}{}
  [\vspace{2pt}\color{cvrule}\titlerule]
\titlespacing*{\section}{0pt}{8pt}{5pt}

\newcommand{\cvheader}[7]{%
  \begin{center}
    {\bfseries\fontsize{20}{23}\selectfont #1}\par
    \vspace{2pt}
    {\fontsize{9.5}{11}\selectfont
      #2 \enspace|\enspace #3 \enspace|\enspace \href{mailto:#4}{#4}\par
      \href{https://#5}{#5} \enspace|\enspace
      \href{https://#6}{#6} \enspace|\enspace
      \href{https://#7}{#7}}
  \end{center}
  \vspace{-3pt}
}

\newcommand{\cvsummary}[1]{%
  {\fontsize{9.7}{12}\selectfont #1\par}
}

\newcommand{\cventry}[4]{%
  \begin{tabularx}{\textwidth}{@{}X@{\hspace{1em}}r@{}}
    \textbf{#1} & #2 \\
    \textit{#3} & \\
  \end{tabularx}
  \if\relax\detokenize{#4}\relax
    \par% no Technologies line: end the paragraph so no blank gap is left
  \else
    \vspace{-1pt}{\fontsize{9.2}{11}\selectfont \textbf{Technologies:} #4\par}
  \fi
  \vspace{1pt}
}

\newenvironment{cvitems}
  {\begin{itemize}[leftmargin=12pt,itemsep=0.6pt,topsep=1pt,parsep=0pt,partopsep=0pt]
   \fontsize{9.2}{11.2}\selectfont}
  {\end{itemize}\vspace{2pt}}

\newenvironment{cvskills}
  {\tabularx{\textwidth}{@{}>{\bfseries}p{0.255\textwidth}X@{}}}
  {\endtabularx}

\newcommand{\cvskill}[2]{#1 & #2 \\}

\newcommand{\cvachievement}[3]{%
  \begin{tabularx}{\textwidth}{@{}X@{\hspace{1em}}r@{}}
    \textbf{#1} & #2 \\
  \end{tabularx}
  \if\relax\detokenize{#3}\relax\else
    \vspace{-1pt}{\fontsize{9.2}{11.2}\selectfont #3\par}
  \fi
  \vspace{4pt}
}

\newcommand{\cveducation}[3]{%
  \begin{tabularx}{\textwidth}{@{}X@{\hspace{1em}}r@{}}
    \textbf{#1} & #2 \\
    \textit{#3} & \\
  \end{tabularx}
}

\endinput
