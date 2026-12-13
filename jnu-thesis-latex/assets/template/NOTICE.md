# 来源与许可

本目录中的 LaTeX 模板（`jnuthesis.cls`、`jnuthesis.tex`、`jnucourse.cls`、`jnucourse.tex`、`refs.bib`、`latexmkrc`、`figs/`、`fonts/README.md`）来自：

- 项目：[SolarAscent/JNU-Thesis-LaTeX-Template](https://github.com/SolarAscent/JNU-Thesis-LaTeX-Template)（`jnuthesis` v2.1 + `jnucourse` v1.0）
- 许可：GNU General Public License v3.0，全文见同目录 [`LICENSE`](LICENSE)

本目录下的文件继续以 GPL-3.0 发布，**不适用**仓库根目录的 MIT 许可。

## 相对上游的修改与新增（2026-06 / 2026-12）

依据学校《本科毕业论文（设计）装订要求及撰写规范》、官方毕业论文 `.dot` 模板与官方课程论文 `.docx` 模板实测，做了以下更新：

1. **新增本科生课程论文模板**（`jnucourse.cls` / `jnucourse.tex`），按 `official/暨南大学本科生课程论文模板.docx` XML 实测校准，与 `jnuthesis.cls` 统一字体方案、32.5bp 行距网格和 GB/T 7714-2015 参考文献配置。
2. 目录中章一级条目的字号调整为 14bp（四号），与官方 `.dot` 实测一致。
3. 重定义 `\supercite`，让上标引用带方括号并压缩连续编号（如 [5-6]），对应规范三（六）1“标注的符号为‘[ ]’，作为上标”。
4. 修复附录图表公式编号（使用 `\thechapter`/`\thesection` 正确输出 `图 A-1`/`表 A-1`/`（式 A-1）`）、超长封面字段自动折行下划线、示例表图排版以及跨平台 `latexmkrc` 配置。

## 其他素材

- `figs/` 中的校徽和校名书法图取自学校官方封面文件，版权归暨南大学所有，仅供本校学生撰写毕业论文使用。
- 上一级 `official/` 目录是学校官方下发的毕业论文 Word 模板、封面、撰写规范与课程论文 Word 模板原件，同样归暨南大学所有，放在这里供核对格式。
