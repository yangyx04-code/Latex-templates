% mikenotes.cls -- Custom LaTeX class for notes
% -----------------------------------------------------
% Usage: \documentclass{note}
% -----------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{note}[2025/12/01 Custom class for QFT notes]

% ------------------------------
% Load Base Class
% ------------------------------
\LoadClass[12pt]{article}

% ------------------------------
% Packages
% ------------------------------
\RequirePackage[margin=0.8in]{geometry}
\RequirePackage{graphicx}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{wasysym}
\RequirePackage{verbatim}
\RequirePackage{bbm}
\RequirePackage{color}
\RequirePackage{tikz}
\RequirePackage[compat=1.1.0]{tikz-feynman}
\RequirePackage{simpler-wick}
\RequirePackage{feynmp-auto}
\RequirePackage{hyperref}
\RequirePackage{siunitx}
\RequirePackage{slashed}
\RequirePackage{setspace}

% ------------------------------
% Spacing and formatting
% ------------------------------
\onehalfspacing
\allowdisplaybreaks[4]

% Equation numbering by subsection
\numberwithin{equation}{subsection}
\renewcommand{\theequation}{\thesubsection.\arabic{equation}}

% ------------------------------
% Section formatting
% ------------------------------
\RequirePackage{titlesec}
\titleformat{\section}
    {\rmfamily\bfseries\fontsize{16pt}{16pt}\selectfont }
    {\thesection}
    {1em}
    {}
\titleformat{\subsection}
    {\rmfamily\bfseries\fontsize{14pt}{14pt}\selectfont }
    {\thesubsection}
    {1em}
    {}
\titleformat{\subsubsection}
    {\rmfamily\fontsize{12pt}{12pt}\selectfont }
    {\thesubsubsection}
    {1em}
    {}

% ------------------------------
% Title setup
% ------------------------------
\RequirePackage{titling}
\setlength{\droptitle}{-3em}
\pretitle{\centering\Large\bfseries}
\posttitle{\par\vspace{0.5em}}
\preauthor{\centering}
\postauthor{\par\vspace{0.5em}}
\predate{\centering}
\postdate{\par\vspace{1em}}

% ------------------------------
% No header/footer by default (clean notes)
% ------------------------------
\RequirePackage{fancyhdr}
\pagestyle{plain}