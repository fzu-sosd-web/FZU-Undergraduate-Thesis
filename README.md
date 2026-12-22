# 福州大学本科生毕业设计（论文）模板

[查看完整样稿](./preview.pdf) · [学校撰写规范](./reference/20.福州大学本科生毕业设计（论文）撰写规范.pdf) · [教务处表格下载](https://jwch.fzu.edu.cn/content.jsp?urltype=news.NewsContentUrl&wbtreeid=1069&wbnewsid=14510)

本项目提供 LaTeX、Word、Typst 三种非官方模板，均使用同一理工类论文示例，涵盖封面、中英文摘要、目录、分章图表与公式、跨章引用、结论、参考文献和致谢。

## 选择写作工具

| 格式 | 写作入口 | 生成论文 |
| --- | --- | --- |
| [LaTeX 使用说明](./latex/README.md) | [latex/main.tex](./latex/main.tex) | 在 VS Code 中构建，或在 Windows 上双击 [latex/build.cmd](./latex/build.cmd) |
| [Word 使用说明](./word/README.md) | [新建论文（DOTX）](./word/福州大学本科生毕业设计（论文）.dotx) · [编辑示例（DOCX）](./word/main.docx) | 更新整个目录，在 Microsoft Word 中导出 PDF |
| [Typst 使用说明](./typst/README.md) | [typst/main.typ](./typst/main.typ) | 使用 Tinymist 预览，或在 Windows 上双击 [typst/build.cmd](./typst/build.cmd) |

LaTeX 和 Typst 各自带有 `font/`、文献库和图片，复制所选目录即可独立写作。两个构建脚本均将结果写入各自的 `build/main.pdf`。Word 文件已嵌入图片和样式，任选一份即可。英文字体需在系统中可用，详见各目录的使用说明。

## 如何核对版式

根目录的 [preview.pdf](./preview.pdf) 是三种格式共用的排版样稿，由 XeLaTeX 和 Biber 生成。三版采用 A4 纸，上、左边距各 25 mm，下、右边距各 20 mm。正文为小四号宋体，行距 20 磅，英文摘要正文为 16 磅行距。

| 样稿页序 | 内容 | 核对重点 |
| --- | --- | --- |
| 1–4 | 封面、中英文摘要、目录 | 两行题目、摘要罗马页码、目录中的章名和页码 |
| 5–7 | 绪论、引文与交叉引用 | 正文从第 1 页开始，奇数页显示论文题目，偶数页显示「福州大学本科生毕业设计（论文）」。第二章回引图 1-1 和表 1-1 |
| 8–10 | 结论、参考文献、致谢 | 不加章号，保留目录条目。文献按首次引用顺序排列 |

三份示例导出均为 10 页，目录均有 13 项。排版软件对中文字距、英文断行、目录点线和数学字形的处理有所不同。更换题目、字体或正文后，按实际内容检查分页。更新共享样稿时，先分别构建三份示例并核对，再用 `latex/build/main.pdf` 更新根目录的 `preview.pdf`。

## 撰写规范与学校原件

仓库内的[《福州大学本科生毕业设计（论文）撰写规范》](./reference/20.福州大学本科生毕业设计（论文）撰写规范.pdf) 标注 **福大教〔2019〕37号**，截至 2026 年 12 月 23 日，它的正文与教务处公开的 2026 届附件一致，可在[教务处实践科通知](https://jwch.fzu.edu.cn/jxtz/sjk.htm)和[下载专区](https://jwch.fzu.edu.cn/xzzq/sjk.htm)中查看。

| 发布日期 | 教务处来源 | 查找位置 |
| --- | --- | --- |
| 2026-01-21 | [关于做好 2026 届本科生毕业设计（论文）工作的通知](https://jwch.fzu.edu.cn/content.jsp?urltype=news.NewsContentUrl&wbtreeid=1039&wbnewsid=14506) | 文末的表格压缩包，第 20 项 |
| 2026-01-26 | [2026 届福州大学本科生毕业设计（论文）表格](https://jwch.fzu.edu.cn/content.jsp?urltype=news.NewsContentUrl&wbtreeid=1069&wbnewsid=14510) | [下载表格包（RAR）](https://jwch.fzu.edu.cn/system/_content/download.jsp?urltype=news.DownloadAttachUrl&owner=1744984858&wbfileid=16763423)，打开 `20.福州大学本科生毕业设计（论文）撰写规范.doc` |

如需在线查阅，先进制造与海洋学院提供了[撰写规范网页版](https://xjzz.fzu.edu.cn/info/1083/3979.htm)（2022-12-29）。从首段到附录 1 之前，网页正文与 2026 届附件一致。

**提交前**请按当届教务处通知和所在学院的补充要求核对版式。若学院指定封面、诚信承诺书或签名页，请使用当届提供的原件。模板中的姓名、年级、日期、正文和文献均为示例。

## 致谢与许可

本模板由[亦瑾](https://github.com/yJader)发起，参考了 [Shifan He 的福州大学研究生毕业论文模板](https://www.overleaf.com/latex/templates/fu-zhou-da-xue-yan-jiu-sheng-bi-ye-lun-wen-mo-ban/pdccsztcptxy)。感谢 [Xiuqi Cui](https://dreambinary.github.io/) 提供的样式建议。欢迎通过 Issue 或 Pull Request 参与改进。

项目采用 [CC BY 4.0](./LICENSE) 许可。

## 参与贡献

如有建议或希望参与改进，请联系 <yjader@foxmail.com>。

## 相关项目

- [FZU-SINTEF-Beamer-Template](https://github.com/yJader/FZU-SINTEF-Beamer-Template): 一个基于sintef主题的福州大学LaTeX幻灯片模板，适用于福州大学的学术报告、课程展示、毕业设计答辩等场合。
- [pdf2pptx](https://github.com/yJader/pdf2pptx): 将pdf转为pptx格式, 并将pdfnote转为pptx的备注
