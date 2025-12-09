# Eisvogel2 Template Components — Offline Reference

Use this when the internet is down: every construct, variable, and package in `templates/eisvogel2.tex`, what it does, and how to change it.

Example build (XeLaTeX/LuaLaTeX for CJK):  
`pandoc -V CJKmainfont="KaiTi" PROJECT_PEPPOL.md -o PROJECT_PEPPOL.pdf --from markdown --template ./templates/eisvogel2.tex --syntax-highlighting=idiomatic --variable tables=none`

## Pandoc Template Mechanics
- `$var$` inserts variable; `$if(var)$...$endif$` conditionals; `$for(list)$...$endfor$` loops.
- Conditionals wrap most optional features (beamer, toc, geometry, bibliography, backgrounds).
- Variables can be passed via `-V name=value` or set in Markdown metadata YAML.

## Build/Engine Requirements
- CJK or system fonts: use XeLaTeX or LuaLaTeX (`-V CJKmainfont="KaiTi"`). pdfTeX falls back to Latin Modern unless overridden.
- Background images and TikZ require graphicx + tikz (already included).

## Document Class & Layout Flow
1) `\documentclass` is `scrartcl` (or `scrbook` if `$book$`, or beamer if `$beamer$`).  
2) Preamble loads typography, language, colors, code listings, tables, headers/footers, float defaults.  
3) Title page (custom TikZ).  
4) Optional page background for the rest (`\backgroundsetup`).  
5) Frontmatter/body/backmatter injection (`$body$`).  
6) TOC/LOF/LOT if enabled.  
7) Bibliography (natbib or biblatex) if provided.

## Title Page (TikZ)
- Full-bleed background: `$titlepage-background$` drawn at `current page.center` with page-sized includegraphics. Zero margins via `\newgeometry{top=0cm,right=0cm,bottom=0cm,left=0cm}`, then `\restoregeometry`.
- Main title block: node at `([shift={(1.8cm,-1cm)}]current page.west)` containing `$title$` (34/38 pt bold) + `$subtitle$` (20/24 pt). Change the `shift` to move it; change `\fontsize{...}` to resize.
- Project description: node at `([shift={(1.8cm,-3.5cm)}]current page.west)` with `$project-description$` italic 12/16. Replace variable or text as needed.
- Contact block (static): node at `([shift={(0.1cm,1.8cm)}]current page.south east)` with the current contact info. Edit text or shift to reposition. To right-align, keep `anchor=south east`.
- (Logo block removed) To re-enable a top-left logo, add a TikZ node similar to the old block: `anchor=north west` with a minipage and your logo text/image at `current page.north west` plus a small positive x/y offset.

## Page Background After Title Page
- `$page-background$` + `$page-background-opacity$` feed `\backgroundsetup` (from `background` package) to apply a background on all pages after the title page. Omit variable to disable. Opacity default is 0.4.

## Fonts & Encodings
- Defaults: Source Sans Pro (text) + Source Code Pro (mono) unless you set `$mainfont$`, `$sansfont$`, `$monofont$`.
- `$CJKmainfont$` used when supplied (e.g., KaiTi). Needs XeLaTeX/LuaLaTeX.
- Math fonts optional: `$mathfont$`. `mathspec`/`unicode-math` guarded by `$mathspec$` and engine checks.
- If no Unicode engine: uses `fontenc` + `inputenc` (T1 + utf8).

## Language Handling
- If `$lang$` provided, babel/polyglossia is configured accordingly; otherwise English defaults.
- Polyglossia used under XeLaTeX/LuaLaTeX, babel under pdfTeX. Additional languages via `$polyglossia-otherlangs$` or `$babel-otherlangs$`.

## Colors, Links, and Hyperref
- `hyperref` with `colorlinks` optional. Variables: `$colorlinks$`, `$linkcolor$`, `$filecolor$`, `$citecolor$`, `$urlcolor$`.
- Default link colors: dark red for links/file, blue for cite/url unless overridden.

## Paragraphs and Lists
- No paragraph indent; `\parskip = 6pt plus 2pt minus 1pt`.
- Lists: `enumitem` enforces tight spacing: `itemsep=2pt`, `topsep=2pt`, `parsep=0`, `partopsep=0` for itemize/enumerate/description. Adjust here to loosen/tighten bullets.

## Headers/Footers (fancyhdr)
- Style `eisvogel-header-footer`: lhead/rhead default to `$title$`/`$date$`; lfoot/rfoot show authors and page number.
- Override with variables: `$header-left$`, `$header-right$`, `$header-center$`, `$footer-left$`, `$footer-right$`, `$footer-center$`.
- Head/foot rules set to 0.4pt.

## Tables
- If `$tables$` is disabled (e.g., `--variable tables=none`), Pandoc won’t emit table environments.
- If enabled: `arrayrulecolor` set to `table-rule-color`; `\heavyrulewidth=0.3ex`; `\arraystretch=1.3`.
- Optional striping if `$table-use-row-colors$`: longtable rows colored via `\rowcolors`. Note the comment about @-expressions in longtable.

## Code Listings (listings)
- Activated when `$listings$` is true (Pandoc sets this when using the listings renderer).
- Style `eisvogel_listing_style`: Java default language; colored background; line numbers unless `$listings-disable-line-numbers$`.
- Honors `$code-block-font-size$` and Pandoc’s `$highlighting-macros$`.
- Custom `\lstdefinelanguage` blocks for Java and XML included.

## Images and Floats
- `graphicx` with helpers `\maxwidth` and `\maxheight` to avoid overflow; default figure placement `H` via `float` package.
- `\setkeys{Gin}{width=\maxwidth,height=\maxheight,keepaspectratio}` scales oversized images.

## Background/TikZ
- `tikz` used only on the title page to position blocks absolutely. Coordinates relative to page anchors like `current page.west` with shifts in cm.

## Blockquotes
- Styled with `mdframed`; gray border and text color; zero left/right padding via a custom environment replacing `quote`.

## Footnotes
- Optional pretty footnotes via `$footnotes-pretty$` (footmisc). Backlinks enabled unless `$footnotes-disable-backlinks$`.

## TOC/LOF/LOT
- Controlled by `$toc$`, `$toc-title$`, `$toc-depth$`, `$toc-own-page$`.  
- LOF/LOT via `$lof$`, `$lot$`.

## Bibliography
- Natbib path: `$natbib$` loads natbib with `$natbiboptions$`; style set by `$biblio-style$`.  
- Biblatex path: `$biblatex$` loads biblatex with `$biblatexoptions$`; resources from `$bibliography$`.  
- CSL refs block supported via `$csl-refs$`.

## Beamer Branch (unused in your workflow)
- Many `$beamer$` guards keep beamer-specific setups isolated. Ignored for normal PDF/article builds.

## Geometry and Margins
- Default geometry for non-beamer pages: margin=2.5cm, include head/foot, centering. Overridable via `$geometry$`.
- Title page overrides geometry to full-bleed, then restores.

## Page Background Ordering
- Title page: custom TikZ background.  
- After title page: if `$page-background$` is set, `\backgroundsetup` applies to subsequent pages. Move the block earlier/later if you need different scope.

## Custom Variables Used in This Fork
- `$title$`, `$subtitle$`, `$project-description$`, `$titlepage-background$`, `$page-background$`, `$page-background-opacity$`, plus standard Pandoc metadata. Contact block is hardcoded (edit directly).

## How to Adjust Common Items (Offline)
- Move title/description/contact: edit TikZ `shift={(x,y)}` values. Negative y moves down; positive up. Positive x moves right; negative left.
- Change contact info: edit the minipage text under the “CONTACT DETAILS” node.
- Re-enable logo: add a node with your logo text/image at `current page.north west` with small positive offsets.
- Tighten/loosen bullets: change `itemsep`/`topsep` in the `enumitem` setup.
- Disable tables: keep `--variable tables=none`. Enable: remove that flag; optionally set `$table-use-row-colors$` to true for striping.
- Change link colors: `-V colorlinks=true -V linkcolor=... -V citecolor=... -V urlcolor=...`.
- Fonts: `-V mainfont="..." -V sansfont="..." -V monofont="..." -V mathfont="..." -V CJKmainfont="KaiTi"`.
- Background opacity: `-V page-background-opacity=0.4` (0=transparent, 1=opaque).

## Troubleshooting
- Undefined reference warnings: ensure every `\label{...}` has a matching `\ref{...}`; check custom hyperlinks or headers.
- CJK not rendering: ensure XeLaTeX/LuaLaTeX is used and font name matches an installed font.
- Title blocks overlapping: adjust y-shifts (e.g., make description y more negative to move it lower).
- Lists too tight/loose: tweak enumitem values.

## Quick Variable Checklist to Pass from Markdown/CLI
- Content: `title`, `subtitle`, `author`, `date`, `project-description`.
- Media: `titlepage-background`, `page-background`, `page-background-opacity`.
- Layout: `colorlinks`, `linkcolor`, `citecolor`, `urlcolor`, `geometry` (if overriding), `tables` (set `none` to disable).
- Fonts: `mainfont`, `sansfont`, `monofont`, `mathfont`, `CJKmainfont`.
- TOC: `toc`, `toc-depth`, `toc-title`, `toc-own-page`.
- Bibliography: `bibliography`, `biblio-title`, `biblatex` or `natbib`.