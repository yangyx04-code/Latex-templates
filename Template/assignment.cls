% miketemplate.cls -- Custom LaTeX class
% -----------------------------------------------------
% Usage: \documentclass{miketemplate}
% -----------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{assignment}

% ------------------------------
% Load Base Class
% ------------------------------
\LoadClass[12pt]{article}

% ------------------------------
% Packages
% ------------------------------

% Math
\RequirePackage{amsmath, amsthm, amssymb, bbm}

% Tables
\RequirePackage{booktabs}
\RequirePackage{multirow}

% Figures
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{subfigure}
\RequirePackage{wrapfig}
\RequirePackage{caption}

% Units & symbols
\RequirePackage{siunitx}
\RequirePackage{gensymb}

% Layout
\RequirePackage[margin=0.8in]{geometry}
\RequirePackage{indentfirst}
\RequirePackage{setspace}
\RequirePackage{color}
\RequirePackage{graphicx}
\RequirePackage[utf8]{inputenc}
\RequirePackage{subfiles}

% Headers/footers
\RequirePackage{fancyhdr}

% TikZ/Feynman
\RequirePackage{feynmp-auto}
\RequirePackage{tikz-feynman}
\tikzfeynmanset{compat=1.1.0}

% Title formatting
\RequirePackage{titlesec}
\RequirePackage{titling}

% Allow display breaks
\allowdisplaybreaks[4]

% ------------------------------
% Customizable Class Options
% ------------------------------
% Users can define these in their main .tex file:
%   \title{...}
%   \author{...}
%   \course{...}
%   \assignment{...}
%   \lefthead{...}
%   \righthead{...}
%   \leftfoot{...}
% ------------------------------------------------------

% Define new user-settable fields
% \newcommand{\course}{}
% \newcommand{\assignment}{}
\newcommand{\lefthead}{}
\newcommand{\righthead}{}
\newcommand{\leftfoot}{}

% Make them overridable
% \renewcommand{\course}[1]{\def\@course{#1}}
% \renewcommand{\assignment}[1]{\def\@assignment{#1}}
\renewcommand{\lefthead}[1]{\def\@lefthead{#1}}
\renewcommand{\righthead}[1]{\def\@righthead{#1}}
\renewcommand{\leftfoot}[1]{\def\@leftfoot{#1}}

% Defaults
% \def\@course{}
% \def\@assignment{}
\def\@lefthead{}
\def\@righthead{}
\def\@leftfoot{}

% ------------------------------
% Section Title Formatting
% ------------------------------
\titleformat{\section}
  {\rmfamily\fontsize{14pt}{14pt}\selectfont}{}{1em}{}

\titleformat{\subsection}
  {\rmfamily\fontsize{12pt}{12pt}\selectfont}{}{1em}{}

\titleformat{\subsubsection}
  {\rmfamily\fontsize{12pt}{12pt}\selectfont}{}{1em}{}

% ------------------------------
% Equation numbering: subsection.eq
% ------------------------------
\numberwithin{equation}{subsection}
\renewcommand{\theequation}{\thesubsection.\arabic{equation}}

% ------------------------------
% Title Setup
% ------------------------------
\setlength{\droptitle}{-3em}
\pretitle{\centering\Large}
\posttitle{\par\vspace{-0.5em}}

% ------------------------------
% Header & Footer
% ------------------------------
\fancypagestyle{plain}{%
    \fancyhf{} % clear all headers/footers
    \fancyfoot[L]{\@leftfoot} % optional: keep footer if you want
}

\pagestyle{fancy} % default for other pages
\fancyhf{} % clear all headers/footers
\fancyhead[L]{\@lefthead}
\fancyhead[R]{\@righthead}
\fancyfoot[C]{\thepage}   % page number in center of footer
\fancyfoot[L]{\@leftfoot}

% ------------------------------
% Custom Title Block
% ------------------------------
\renewcommand{\maketitle}{%
    \begin{center}
        {\Large \bfseries \thetitle}\\[0.5em]
        {\normalsize \theauthor}\\[0.3em]
        {\normalsize \today}\\
    \end{center}
    \vspace{1em}
}

% End of class file
