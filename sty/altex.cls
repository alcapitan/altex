\NeedsTeXFormat{LaTeX2e}
\ProvidesPackage{altex}[2026/05/11 Altex]

% support utf-8 and french language
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage[french]{babel}

% page format
\LoadClass[11pt, a4paper]{article}
\RequirePackage[a4paper, margin=2.5cm, footskip=1cm]{geometry}
\RequirePackage{helvet} % font Helvetica
\renewcommand{\familydefault}{\sfdefault} % default font becomes sans-serif (Helvetica)
\RequirePackage{titling} % save title for pagination

% colors
\RequirePackage{xcolor}
\definecolor{accentColor}{HTML}{b4155e}

% titles customization
\RequirePackage{titlesec}
\titleformat{\section}
  {\color{accentColor}\normalfont\huge\bfseries}  % bfseries means bold
  {\thesection}                                    % numerotation
  {1em}                                            % space between numerotation and title
  {}                                               % pre-code
\titleformat{\subsection}
  {\color{accentColor}\normalfont\Large\bfseries}
  {\thesubsection}
  {1em}
  {}
\titleformat{\subsubsection}
  {\color{accentColor}\normalfont\large\bfseries}
  {\thesubsubsection}
  {1em}
  {}

% links
\RequirePackage[normalem]{ulem}
\RequirePackage{hyperref}

\hypersetup{
  colorlinks=true,
  allcolors=accentColor, % links are colored with accentColor
  destlabel=true,        % anchors for links
}

\let\oldhref\href
\renewcommand{\href}[2]{\oldhref{#1}{\uline{#2}}}

\let\oldurl\url
\renewcommand{\url}[1]{\uline{\oldurl{#1}}}

% table of contents
\RequirePackage{tocloft}
\renewcommand{\cfttoctitlefont}{\color{accentColor}\Huge\bfseries}
\renewcommand{\cftsecfont}{\color{accentColor}}
\renewcommand{\cftsecpagefont}{\color{accentColor}}
\renewcommand{\cftsubsecfont}{\color{accentColor}}
\renewcommand{\cftsubsecpagefont}{\color{accentColor}}
\renewcommand{\cftsubsubsecfont}{\color{accentColor}}
\renewcommand{\cftsubsubsecpagefont}{\color{accentColor}}
\renewcommand{\cftdot}{\color{accentColor}.}

% pagination
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\pagestyle{fancy}
\makeatletter
\fancyhead{} % vide les en-têtes
% top line
\renewcommand{\headrulewidth}{0.4pt}
\fancyhead[C]{\@title} % titre du document à gauche
% bottom line
\renewcommand{\footrulewidth}{0.4pt}
\fancyfoot[C]{%
    \color{black}
    \thepage\ / {\hypersetup{linkcolor=black}\pageref{LastPage}}
}
\makeatother
