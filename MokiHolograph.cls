% Copyright (C) 2026 Moki
% SPDX-License-Identifier: LPPL-1.3c
%
% This work may be distributed and/or modified under
% the terms of the LaTeX Project Public License,
% version 1.3c.
%
% https://www.latex-project.org/lppl/lppl-1-3c.txt
%
% LPPL maintenance status: maintained.
% Current Maintainer: Moki.
%
% This work consists of all files listed in manifest.txt.

\NeedsTeXFormat{LaTeX2e}[2022/06/01]

\ProvidesClass{MokiHolograph}
    [2026/12/30 v0.1 Moki's personal book class]

% ==============================================================
% Class Options
% ==============================================================

\newcommand{\MokiTheme}{blue}
\newcommand{\MokiLang}{en}
\newcommand{\MokiFont}{default}
\newcommand{\MokiMathFont}{default}
\newcommand{\MokiLayout}{classic}
\newcommand{\MokiLineSpread}{1.10}
\newcommand{\MokiChapterStyle}{fancy}
\newcommand{\MokiTheoremStyle}{boxed}
\newcommand{\MokiHeaderStyle}{fancy}
\newcommand{\MokiCoverStyle}{geometric}
\newcommand{\MokiTOCStyle}{modern}
\newcommand{\MokiLinkStyle}{colored}
\newcommand{\MokiBaseFontSize}{}
\newcommand{\MokiBibStyle}{none}
\newcommand{\MokiBibFormat}{standard}
\newcommand{\MokiFooterStyle}{auto}
\newcommand{\MokiChapterPageStyle}{plain}
\newcommand{\MokiIndexEnabled}{false}
\newcommand{\MokiGlossaryEnabled}{false}
\newcommand{\MokiAcronymsEnabled}{false}
\newcommand{\MokiNomenclatureEnabled}{false}
\newcommand{\MokiChapterOpen}{auto}
\newcommand{\MokiBlankPage}{normal}
\newcommand{\MokiFrontNumbering}{roman}
\newcommand{\MokiMainNumbering}{arabic}

% \DeclareKeys{
%     theme        .store = \MokiTheme,
%     lang         .store = \MokiLang,
%     font         .store = \MokiFont,
%     mathfont     .store = \MokiMathFont,
%     layout       .store = \MokiLayout,
%     linespread   .store = \MokiLineSpread,
%     chapterstyle .store = \MokiChapterStyle,
%     theoremstyle .store = \MokiTheoremStyle,
%     headerstyle  .store = \MokiHeaderStyle,
%     coverstyle   .store = \MokiCoverStyle,
%     tocstyle     .store = \MokiTOCStyle,
%     linkstyle    .store = \MokiLinkStyle
% }

\ExplSyntaxOn

\DeclareKeys[MokiHolograph]{

    theme .choices:nn = {blue,forest,mono,wine}
        { \edef\MokiTheme{\l_keys_choice_tl} },

    lang .choices:nn = {en,cn,fr,de,ja}
        { \edef\MokiLang{\l_keys_choice_tl} },

    font .choices:nn = {default,palatino,times}
        { \edef\MokiFont{\l_keys_choice_tl} },

    mathfont .choices:nn = {default,stix,pagella}
        { \edef\MokiMathFont{\l_keys_choice_tl} },

    layout .choices:nn = {classic,compact,notes}
        { \edef\MokiLayout{\l_keys_choice_tl} },

    linespread .code:n =
        {
            \regex_match:nnTF
                { \A [0-9]+ ( \. [0-9]+ )? \Z }
                {#1}
            {
                \fp_compare:nNnTF {#1} > {0}
                {
                    \def\MokiLineSpread{#1}
                }
                {
                    \ClassError{MokiHolograph}
                        {Invalid~line~spread~value}
                        {Line~spread~must~be~positive.}
                }
            }
            {
                \ClassError{MokiHolograph}
                    {Invalid~line~spread~format}
                    {Please~enter~a~positive~decimal~number.}
            }
        },

    chapterstyle .choices:nn = {classic,fancy,geometric}
        { \edef\MokiChapterStyle{\l_keys_choice_tl} },

    theoremstyle .choices:nn = {classic,boxed}
        { \edef\MokiTheoremStyle{\l_keys_choice_tl} },

    headerstyle .choices:nn = {classic,fancy}
        { \edef\MokiHeaderStyle{\l_keys_choice_tl} },

    coverstyle .choices:nn = {classic,geometric,prism}
        { \edef\MokiCoverStyle{\l_keys_choice_tl} },

    tocstyle .choices:nn = {classic,modern}
        { \edef\MokiTOCStyle{\l_keys_choice_tl} },

    linkstyle .choices:nn = {colored,hidden}
        { \edef\MokiLinkStyle{\l_keys_choice_tl} },

    fontsize .code:n =
    {
        \regex_match:nnTF
            { \A [0-9]+ ( \. [0-9]+ )? pt \Z }
            {#1}
        {
            \dim_compare:nNnTF {#1} > {0pt}
            {
                \def\MokiBaseFontSize{#1}
            }
            {
                \ClassError{MokiHolograph}
                    {Invalid~font~size}
                    {Font~size~must~be~positive.}
            }
        }
        {
            \ClassError{MokiHolograph}
                {Invalid~font~size}
                {Please~use~a~value~such~as~12pt~or~12.5pt.}
        }
    },

    bibstyle .choices:nn =
    {
        none,
        numeric,
        numeric-comp,
        numeric-super,
        numeric-comp-super,
        authoryear,
        alphabetic
    }
    {
        \edef\MokiBibStyle{\l_keys_choice_tl}
    },

    bibformat .choices:nn =
    {
        standard,
        gb7714-2005,
        gb7714-2015,
        gb7714-2025
    }
    {
        \edef\MokiBibFormat{\l_keys_choice_tl}
    },

    footerstyle .choices:nn =
        {auto,center,outer,inner,none}
    {
        \edef\MokiFooterStyle{\l_keys_choice_tl}
    },
    
    chapterpagestyle .choices:nn =
        {plain,normal,empty}
    {
        \edef\MokiChapterPageStyle{\l_keys_choice_tl}
    },

    index .choices:nn = {true,false}
    {
        \edef\MokiIndexEnabled{\l_keys_choice_tl}
    },
    
    glossary .choices:nn = {true,false}
    {
        \edef\MokiGlossaryEnabled{\l_keys_choice_tl}
    },
    
    acronyms .choices:nn = {true,false}
    {
        \edef\MokiAcronymsEnabled{\l_keys_choice_tl}
    },
    
    nomenclature .choices:nn = {true,false}
    {
        \edef\MokiNomenclatureEnabled{\l_keys_choice_tl}
    },

    chapteropen .choices:nn = {auto,right,any}
    {
        \edef\MokiChapterOpen{\l_keys_choice_tl}
    },
    
    blankpage .choices:nn = {normal,empty}
    {
        \edef\MokiBlankPage{\l_keys_choice_tl}
    },
    
    frontnumbering .choices:nn = {roman,Roman,arabic}
    {
        \edef\MokiFrontNumbering{\l_keys_choice_tl}
    },
    
    mainnumbering .choices:nn = {arabic,roman,Roman}
    {
        \edef\MokiMainNumbering{\l_keys_choice_tl}
    },

}

\ExplSyntaxOff

\DeclareUnknownKeyHandler[MokiHolograph]{
    \PassOptionsToClass{\CurrentOption}{book}
}

\ProcessKeyOptions[MokiHolograph]

% ==============================================================
% Base class
% ==============================================================

\LoadClass{book}

% ==============================================================
% Required Packages
% ==============================================================

\RequirePackage{iftex}
\RequirePackage{amsmath}
\RequirePackage{amsthm}
\RequirePackage{etoolbox}

% ==============================================================
% User Commands
% ==============================================================

\newcommand{\accenttext}[1]{%
    \textcolor{mokiaccent}{#1}%
}

% ==================================================
% Core packages and engine detection
% ==================================================

\ifPDFTeX
    \ClassInfo{MokiHolograph}{Using pdfLaTeX}
\fi 

\ifXeTeX
    \ClassInfo{MokiHolograph}{Using XeLaTeX}
\fi

\ifLuaTeX
    \ClassInfo{MokiHolograph}{Using LuaLaTeX}
\fi

\ExplSyntaxOn
\cs_new_eq:NN \MokiStringCase \str_case:VnF 
\ExplSyntaxOff


% ==================================================
% Internal Modules
% ==================================================

\RequirePackage{MokiHolograph-language}
\RequirePackage{MokiHolograph-localization}
\RequirePackage{MokiHolograph-fonts}

% Apply custom base font size
\ifdefempty{\MokiBaseFontSize}
{}
{
    \RequirePackage[
        fontsize=\MokiBaseFontSize
    ]{fontsize}
}

\RequirePackage{MokiHolograph-layout}
\RequirePackage{MokiHolograph-colors}
\RequirePackage{MokiHolograph-headings}
\RequirePackage{MokiHolograph-header}
\RequirePackage{MokiHolograph-cover}
\RequirePackage{MokiHolograph-bibliography}
\RequirePackage{MokiHolograph-index}
\RequirePackage{MokiHolograph-navigation}
\RequirePackage{MokiHolograph-references}
\RequirePackage{MokiHolograph-theorems}
\RequirePackage{MokiHolograph-metadata}
\RequirePackage{MokiHolograph-appendix}
\RequirePackage{MokiHolograph-glossary}
\RequirePackage{MokiHolograph-pagination}

% ======================================================
% User Configuration Interface
% ======================================================

\ExplSyntaxOn

\keys_define:nn { moki/setup }
{
    theme .code:n =
    {
        \MokiSelectTheme{#1}
    },

    linespread .code:n =
    {
        \SetKeys[MokiHolograph]{linespread={#1}}
        \MokiApplyLineSpread
    },

    linkstyle .code:n =
    {
        \SetKeys[MokiHolograph]{linkstyle={#1}}
        \MokiApplyLinkStyle
    },

    unknown .code:n =
    {
        \ClassError{MokiHolograph}
            {Unsupported~mokisetup~key~
             '\l_keys_key_str'}
            {Use~theme,~linespread~or~linkstyle.~
             Other~options~must~be~set~
             in~the~documentclass~options.}
    }
}

\NewDocumentCommand{\mokisetup}{m}
{
    \keys_set:nn { moki/setup } {#1}
}

\ExplSyntaxOff

\@onlypreamble\mokisetup

% ======================================================
% Configuration Diagnostics
% ======================================================

\NewDocumentCommand{\mokishowconfig}{}{%
    \typeout{========================================}%
    \typeout{MokiHolograph v0.1 Configuration}%
    \typeout{========================================}%
    \typeout{Language          : \MokiLang}%
    \typeout{Theme             : \MokiTheme}%
    \typeout{Font              : \MokiFont}%
    \typeout{Math font         : \MokiMathFont}%
    \typeout{Base font size    : \MokiBaseFontSize}%
    \typeout{Layout            : \MokiLayout}%
    \typeout{Line spread       : \MokiLineSpread}%
    \typeout{Chapter style     : \MokiChapterStyle}%
    \typeout{Theorem style     : \MokiTheoremStyle}%
    \typeout{Header style      : \MokiHeaderStyle}%
    \typeout{Footer style      : \MokiFooterStyle}%
    \typeout{Chapter pagestyle : \MokiChapterPageStyle}%
    \typeout{Cover style       : \MokiCoverStyle}%
    \typeout{TOC style         : \MokiTOCStyle}%
    \typeout{Link style        : \MokiLinkStyle}%
    \typeout{Bibliography style: \MokiBibStyle}%
    \typeout{Bibliography format: \MokiBibFormat}%
    \typeout{Index             : \MokiIndexEnabled}%
    \typeout{Glossary          : \MokiGlossaryEnabled}%
    \typeout{Acronyms          : \MokiAcronymsEnabled}%
    \typeout{Nomenclature      : \MokiNomenclatureEnabled}%
    \typeout{Chapter opening   : \MokiChapterOpen}%
    \typeout{Blank page style  : \MokiBlankPage}%
    \typeout{Front numbering   : \MokiFrontNumbering}%
    \typeout{Main numbering    : \MokiMainNumbering}%
    \typeout{========================================}%
}

\endinput