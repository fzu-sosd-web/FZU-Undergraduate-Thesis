#import "template.typ": thesis, definition, end-heading

// 题目在封面分作两行，摘要和页眉自动拼接。短题目可将 subtitle 留空。
#show: thesis.with(
  title: "福州大学本科生毕业论文",
  subtitle: "排版示例",
  title-en: "Thesis Formatting at Fuzhou University",
  author: "请填写姓名",
  student-id: "请填写学号",
  college: "计算机与大数据学院",
  major: "计算机科学与技术",
  grade: "20XX 级",
  date: "20XX 年 X 月 X 日",
  abstract-zh: [
    本科生毕业论文在定稿前往往要经过多次修改。增加一幅插图，可能使后面几张图的编号发生变化；在绪论中补充一段文字，也可能使目录中的页码失效。为了说明这些变化在论文中怎样传递，本文以一篇包含中英文摘要、两章正文和参考文献的短文为例，给出从安排章节到核对打印稿的完整过程。

    示例先将封面题目分成两行，并在中文摘要和正文奇数页的页眉中使用完整题目。随后按章、节和小节组织正文，用同一组标题生成目录。第一章以两个互不重叠的样本组为例，说明怎样在正文中引出公式、解释符号和标注序号。三线表列出常用的字号，校训图则用来说明插图与图题的相对位置。第二章列举期刊论文、会议论文和电子资源的引用方式，并从第二章回引第一章的图表，检查读者能否根据编号找到对应内容。

    核对时分别查看正文中的引用、图表旁的题注和目录中的页码。同一章中的图和表分别从一开始编号。引用上一章的插图时，图号仍保留该图所在的章号。摘要和正文各自编排页码，目录中的页码与读者翻到的印刷页码相符。导出论文后，逐页查看标题是否与下文分离、图题是否随图换页、文献条目是否跨页断开。

    上述检查可以在内容修改后重复进行。即使两份文档的页数相同，读者仍需核对文字、编号和实际落在纸面上的位置，才能判断它们是否适合提交。
  ],
  keywords-zh: ("毕业论文", "版式设计", "交叉引用"),
  abstract-en: [
    An undergraduate thesis may go through many revisions before submission. Inserting a figure can change the numbers of all subsequent figures in the same chapter. Adding a paragraph to the introduction can move a section to another page without changing its title. This example follows a short thesis through these changes and shows how to check the printed copy against its contents and references.

    The example begins with a title set on two lines on the cover. The same words appear together above the Chinese abstract and at the top of odd pages in the main text. The headings that divide the text into chapters, sections and subsections also supply the entries in the table of contents. The first chapter uses two disjoint groups of observations to show how to introduce an equation, explain its symbols and refer to it by number. A table lists the type sizes used in the thesis. An illustration of the university motto shows where a caption belongs in relation to an image.

    The second chapter cites a journal article, a conference paper and an online resource. It also refers back to the table and the illustration in the first chapter. A reader can use these references to check whether the chapter number in each caption still identifies the original location. Figures and tables have separate sequences, so the first figure and the first table in a chapter can share the same number. The abstracts and the main text also have separate page sequences. Each entry in the contents should lead to the page that carries the printed number beside that entry.

    The last step is to examine the exported document one page at a time. A heading should stay with the paragraph that follows it. A caption should stay with its illustration, and a single reference should fit on one page. These checks can be repeated after each revision. Two copies may have the same number of pages even when a heading, a caption or a reference has moved. Comparing the words and numbers on each page with their positions on the printed sheet helps the author identify the differences that matter before submission.
  ],
  keywords-en: ("undergraduate thesis", "page layout", "cross-references"),
)

// 诚信承诺书按当届要求另行准备。章标题自动另起一页。
= 绪论

== 基本使用说明

正文按章组织。每章另起一页，图、表和公式分别从一开始编号。

下面用两个样本组说明公式、题注和交叉引用的写法。

设 $b$ 和 $c$ 分别表示两组样本的数量，总数 $a$ 按下式计算。

$ a = b + c $ <eq-total>

#definition[两组样本互不重叠时，样本总数等于各组数量之和。]

两组样本的总数可由 @eq-total 求得。

@tab-example 给出了常用字号，@fig-example 展示了插图与图题的位置。

#figure(
  table(
    columns: (auto, auto, auto),
    table.hline(stroke: 0.9pt),
    table.header([*项目*], [*字体*], [*字号*]),
    table.hline(stroke: 0.45pt),
    [章标题], [黑体], [小二],
    [一级节标题], [黑体], [三号],
    [二级节标题], [黑体], [小三],
    [三级节标题], [黑体], [小四],
    [正文], [宋体], [小四],
    [表题与图题], [宋体], [五号],
    [参考文献], [宋体], [五号],
    [正文页眉], [宋体], [五号],
    table.hline(stroke: 0.9pt),
  ),
  caption: [论文常用字体与字号],
) <tab-example>

校训图中的“明德至诚，博学远志”采用竖排。缩放图片时应保留原有比例，确保图中文字在打印后仍然清晰。

#figure(
  image("assets/FZU-motto.pdf", width: 30%),
  caption: [福州大学校训],
) <fig-example>

== 标题层次

同一级标题采用相同的字号和间距。目录中的标题文字与正文一致，读者可以从目录直接找到相应章节。

=== 小节示例

小节标题的编号由章号、节号和小节号组成。增加小节后，应更新目录，并检查相邻标题的顺序。

== 字体样式

下列两行分别展示四种中文字体的常规字形与加粗字形。

#text(font: "SimSun")[宋体]　#text(font: "KaiTi")[楷体]　#text(font: "SimHei")[黑体]　#text(font: "FangSong")[仿宋]

#strong[#text(font: "SimSun")[加粗宋体]　#text(font: "KaiTi")[加粗楷体]　#text(font: "SimHei")[加粗黑体]　#text(font: "FangSong")[加粗仿宋]]

= 引文与交叉引用

== 文献引用

文献按首次引用的顺序排列。下文以期刊论文、会议论文和电子资源为例，说明正文中的序号如何对应文末的著录条目。

关于不确定条件下的决策，可参阅累积前景理论的研究 @tversky1992advances。如需了解 Raft 一致性算法，可查阅会议论文 @ongaro2014search 和项目网站 @ongaro2014raft。动态心跳机制的改进见中文期刊论文 @TLAA202502013。

== 跨章引用

第一章的 @tab-example 列出了标题和正文使用的字号， @fig-example 给出了校训图。跨章引用保留图表所在章的章号。

核对时，从本页的引用跳转到第一章，先检查题注，再回到本页查看上下文。若在第一章新增插图，应同时核对图题、正文中的引用和目录页码。

#end-heading[结论]

本文用一份本科生毕业论文排版示例，说明了修改文章内容后需要核对的几处对应关系。封面上的两行题目合在一起，构成摘要上方的中文题目和正文奇数页的页眉。目录把章节标题与印刷页码对应起来。正文中的图表编号和文献序号则帮助读者从论述回到插图、数据和出处。

以第一章的三线表和校训图为例，两者虽然都用到本章的第一个序号，表和图的含义却很清楚。把校训图移到章内其他位置时，表格的序号不受影响。如果在校训图前插入另一幅图，除了检查图下方的题注，还要查看第二章中引用校训图的句子。只看插图所在的页面，容易漏掉出现在其他章节中的引用。

论文定稿时，可以先从目录抽查几个节标题，再按正文出现的顺序核对公式、插图、表格与文献。对于篇幅较长的论文，还要留意跨页表格的表头、图题与插图的位置，以及参考文献条目是否完整。本文的示例只展示了短表和单幅插图，不能覆盖所有排版情况。遇到尺寸较大的图纸、较长的推导或多页附录时，应结合实际内容检查打印效果，并按照所在学院的要求调整。

#end-heading[参考文献]
#bibliography("references.bib", title: none, style: "gb-7714-2015-numeric")

// #end-heading[附录 1　补充材料]

#end-heading[致#h(2em)谢]

在此感谢指导教师和在研究、实验及论文撰写过程中给予帮助的人员。
