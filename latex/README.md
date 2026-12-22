# 福州大学本科生毕业设计（论文）LaTeX 模板

[共享样稿](../preview.pdf) · [主文件](./main.tex) · [学校撰写规范](../reference/20.福州大学本科生毕业设计（论文）撰写规范.pdf) · [其他格式与教务处表格](../README.md)

## 编译

保留整个 `latex/` 目录。需要 XeLaTeX、Biber、`ctex` 和 `biblatex-gb7714-2015` 等宏包。中文字体按文件名从 [font](./font/) 读取，英文使用系统中的 Times New Roman 和 Arial Black。

- **VS Code**　安装 LaTeX Workshop，打开仓库根目录或单独打开 `latex/`，选中 [main.tex](./main.tex)，点击右上角「构建 LaTeX 项目」或按 `Ctrl+Alt+B`。
- **Windows**　双击 [build.cmd](./build.cmd)，或在本目录的 PowerShell 中运行 `.\build.cmd`。
- **终端**　若已配置 `latexmk` 及 Perl，在本目录运行 `latexmk -xelatex -outdir=build main.tex`。
- **Overleaf**　上传此目录内的源码、字体和素材，选择 `main.tex` 为主文件，编译器选 XeLaTeX。若服务器缺少英文字体，需要另行配置。

工作区配方和 Windows 脚本均依次运行 XeLaTeX、Biber、XeLaTeX、XeLaTeX，不依赖 `latexmk`。以上本地构建方式都将论文及中间文件写入 `build/`，最终文件为 `build/main.pdf`。直接运行不带输出目录参数的 `xelatex main.tex` 会写入当前目录。

## 修改内容

| 位置 | 用途 |
| --- | --- |
| [main.tex](./main.tex) | 填写 `\contenttitle`、`\contenttitleSecond`、`\author`、`\studentid`、`\institute`、`\major`、`\studentgrade` 和 `\date`。第二行题目可留空，中文摘要题目与正文奇数页页眉自动同步 |
| [text/titlepage-define.tex](./text/titlepage-define.tex) | 封面布局和校内、校外指导教师签名栏 |
| [text/Abstract.tex](./text/Abstract.tex) | 修改英文题目、中英文摘要和关键词 |
| [text/Chapter_1.tex](./text/Chapter_1.tex)、[text/Chapter_2.tex](./text/Chapter_2.tex) | 图表、公式、定义和跨章引用示例。添加章节时，在 `main.tex` 的结论前插入 `\input{text/Chapter_3}`，用 `\section` 开章，图表和公式按章自动计数 |
| [text/Conclusion.tex](./text/Conclusion.tex) | 单独成章的结论，保留目录条目并省略章号 |
| [text/reference.bib](./text/reference.bib)、[text/Reference.tex](./text/Reference.tex) | 编辑文献库，正文用 `\cite{键名}` 引用，文末按首次引用顺序列出条目 |
| [text/Acknowledgement.tex](./text/Acknowledgement.tex) | 填写致谢 |
| [text/pre-defined.tex](./text/pre-defined.tex)、[assets](./assets/) | 宏包、版式、字体路径和校名等素材 |

**清理编译文件时请保留 `text/reference.bib`。** 这是可编辑的 BibTeX 文献库，由 `\addbibresource{text/reference.bib}` 加载。Biber 读取 `build/main.bcf` 和文献库，生成 `build/main.bbl` 与 `build/main.blg`。本地重新构建时可以清空 `build/`。

需要学校指定封面时，可把封面导出为 `text/cover.pdf`，将 `main.tex` 中的 `\maketitle` 替换为 `\includepdf[pages={1}]{text/cover.pdf}`。诚信承诺书也可按主文件中的注释插入当届 PDF。`text/Titlepage.tex` 与 `text/Statement_bak.tex` 为历史文件，默认没有载入。

## 致谢与相关项目

模板作者亦瑾（<yjader@foxmail.com>）参考了 [Shifan He 的福州大学研究生毕业论文模板](https://www.overleaf.com/latex/templates/fu-zhou-da-xue-yan-jiu-sheng-bi-ye-lun-wen-mo-ban/pdccsztcptxy)。感谢 [Xiuqi Cui](https://dreambinary.github.io/) 的样式建议。

- [FZU-SINTEF-Beamer-Template](https://github.com/yJader/FZU-SINTEF-Beamer-Template) 可用于学术报告、课程展示和毕业答辩。
- [pdf2pptx](https://github.com/yJader/pdf2pptx) 可将 PDF 转成 PPTX，并将 PDF 批注转为幻灯片备注。
