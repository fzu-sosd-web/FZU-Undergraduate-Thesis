# 福州大学本科生毕业设计（论文）Typst 模板

[共享样稿](../preview.pdf) · [写作入口](./main.typ) · [版式定义](./template.typ) · [学校规范与表格](../README.md)

## 编译

保留整个 `typst/` 目录。在 Windows 上可直接双击 [build.cmd](./build.cmd)，生成 `build/main.pdf`。本模板在 Typst 0.15.1 上验证，使用内置文献样式，无需在线下载模板包。

也可以在本目录打开终端。第一次运行先创建 `build` 目录，后续直接执行编译命令。

```sh
mkdir build
typst compile --font-path font main.typ build/main.pdf
```

边写边编译可运行 `typst watch --font-path font main.typ build/main.pdf`。在 VS Code 中打开仓库根目录或单独打开 `typst/` 时，工作区已为 Tinymist 配好字体路径和 PDF 导出位置。

[font](./font/) 内含宋体、黑体、楷体和仿宋。Typst 按字体族名称选字，命令行的 `--font-path font` 让它搜索这个目录。英文使用系统中的 Times New Roman 和 Arial Black。校名与校训保存在 [assets](./assets/) 中。

## 写作

1. 在 [main.typ](./main.typ) 顶部的 `thesis.with(...)` 填写题目、姓名、学号、学院、专业、年级和日期。`title` 与 `subtitle` 分属封面的两行，中文摘要和奇数页页眉会拼接这两行。短题目可将 `subtitle` 设为 `""`。
2. 修改 `title-en`、中英文摘要和关键词。摘要使用罗马页码，正文从第 1 页开始。
3. 用 `= 绪论`、`== 研究背景`、`=== 研究问题` 表示各级标题。章标题自动换页。结论、附录或致谢等无编号标题用 `#end-heading[结论]`。
4. 复制示例的图、表、公式或 `#definition[定义内容]`。编号按章重置。图、表、公式后面的 `<标签>` 必须唯一，在正文中用 `@标签` 引用。
5. 将文献写入 [references.bib](./references.bib)，在正文中用 `@ongaro2014search` 等键名引用。文末使用 GB/T 7714—2015 顺序编码制，按实际引用生成条目。

版式集中在 [template.typ](./template.typ)，日常写作只需改正文和文献库。诚信承诺书、签名页等使用当届学校或学院材料。
