# MathRaft Harness

**数学科研：理论推导与证明核验。**

AI co-mathematician for mathematical discovery, theorem derivation, proof review, **Lean verification**, and Python checks—from papers to research branches and LaTeX/PDF. For mathematics, control theory, optimization, and PDEs.

面向数学研究的 Windows 桌面助手，将文献阅读、研究规划、理论推导、证明核验、数值实验与论文写作放在同一个工作台中。支持中文与英文交流。

![Version 2.4.6](https://img.shields.io/badge/version-2.4.6-blue)
![Windows x64](https://img.shields.io/badge/platform-Windows%20x64-0078D4)
![Lean 4](https://img.shields.io/badge/proof-Lean%204-5C2D91)
![中文 English](https://img.shields.io/badge/language-中文%20%2F%20English-198754)

[下载安装](#下载安装) · [Lean 依赖与配置](docs/LEAN_SETUP.md) · [功能演示](#功能演示) · [QQ 交流群](#qq-交流群)

![MathRaft Harness：为数学研究而构建](assets/workbench-overview.png)

## 下载安装

当前版本：**2.4.6 · Windows x64**。

| 下载入口 | 链接 | 提取码 |
| --- | --- | --- |
| 百度网盘 | [MathRaft_Harness](https://pan.baidu.com/s/1MVrbVW2yDlDsepfMNm6Xqg?pwd=dk6k) | `dk6k` |
| 夸克网盘 | [MathRaft_Harness](https://pan.quark.cn/s/0e11f929cfce) | 无 |

安装文件：`MathRaft-Harness-2.4.6-Windows-x64-Setup.exe`，约 **102 MiB**。校验值见 [SHA256SUMS-2.4.6.txt](checksums/SHA256SUMS-2.4.6.txt)。

1. 下载安装包，安装到非 C 盘目录，例如 `D:\MathRaftHarness`。
2. 打开软件，在顶部“密钥”中添加自己的模型 API 密钥；支持保存多把、切换、重命名、测试和移除。
3. 打开资料工作区，从普通聊天开始，或切换到“基础数学”“运筹学与控制论”。
4. 需要形式化证明时，按 [Lean 安装说明](docs/LEAN_SETUP.md) 配置 Lean、Mathlib 与 REPL。

普通聊天无需另外安装 Python、Node.js 或 Lean。桌面窗口使用 Microsoft Edge WebView2；系统缺少时可从 [微软官方页面](https://developer.microsoft.com/microsoft-edge/webview2/#download-section) 安装 Evergreen Runtime。

## 研究工作台

| 能力 | 使用方式 |
| --- | --- |
| 普通聊天与研究模式 | 默认普通聊天，可切换基础数学、运筹学与控制论；普通模式不自动加载研究规范或工作区资料，明确提出需求后再按需读取。 |
| 文献与研究方向 | 阅读用户提供的文献；配置自己的 Semantic Scholar API 后，可检索相关论文并辅助寻找研究问题。 |
| 理论推导与证明核验 | 梳理假设、推导定理、检查论证缺口、探索反例，并使用 Python 进行计算检查。 |
| Lean 形式化验证 | 在匹配的 Lean 项目环境中检查证明、分析和补全部分证明，并执行最终严格验证。 |
| 团队协作与研究分支 | 普通研究对话支持团队协作与独立研究分支，便于对不同思路分别推进与比较。 |
| 单导师自动研究 | 数学导师在同一对话中推进文献、规划、理论、实验和写作，右侧显示进度；用户可在原对话补充条件或调整方向。 |
| 实验与论文 | 执行数值实验、查看结果图，整理 LaTeX/BibTeX/插图并编译 PDF；最终论文文件直接保存到工作区。 |
| 对话体验 | 流式公式渲染、整条回复复制 Markdown、鼠标选择复制、多模型与推理强度切换。 |

自动研究和团队研究是不同的使用方式：当前自动研究模板由数学导师在同一对话完成，普通研究对话保留团队协作能力。

配置 Semantic Scholar 后，自动研究可开展文献检索，并正常组织引言与相关工作；必要全文由用户自行获取并放入工作区。未配置时，基于用户提供的文献开展研究，自动论文省略引言与相关工作。申请入口：[Semantic Scholar API](https://www.semanticscholar.org/product/api)。

## 功能演示

以下图片逐张展示实际软件界面，涵盖不同研究案例。

### 从问题与文献开始

在对话中讨论问题、阅读数学公式与推导，并查看检索到的相关文献。

![数学问题与推导对话](assets/math-conversation.png)

![相关文献检索](assets/literature-search.png)

### 理论推导与 Lean 形式化验证

对照 Lean 源码与验证结果核对形式化证明。图中的验证结果对应示例中实际注册的 Lean 命题。

![Lean 源码与形式化验证结果](assets/lean-verification.png)

**Lean、Mathlib 与 REPL 需要单独配置**，安装包不包含完整 Lean 依赖环境。提供官方依赖下载入口、匹配版本和 Windows 配置步骤：[Lean 依赖与配置指南](docs/LEAN_SETUP.md)。

### 团队协作与独立研究分支

将不同方法分成研究分支，查看团队进度与各路线的结果，选择值得继续推进的方向。

![研究团队协作](assets/agent-collaboration.png)

![独立研究分支](assets/research-branches.png)

### 实际实验与论文 PDF

在工作台中查看实验图，再组织研究结果、引用与 LaTeX 源稿，预览编译后的论文。

![数值实验与结果图](assets/numerical-experiments.png)

![论文写作与 PDF 预览](assets/paper-pdf.png)

## Lean 依赖速览

完整 Lean 研究环境包括 **Git、elan、Lean 4/Lake、Mathlib 和匹配版本的 Lean REPL**。本仓库给出 `Lean 4.35.0 + Mathlib v4.35.0 + REPL v4.35.0` 的固定版本示例；已有项目应遵循自己的 `lean-toolchain`。

| 依赖 | 官方入口 |
| --- | --- |
| Git for Windows | [安装程序](https://git-scm.com/download/win) |
| elan | [官方发布页](https://github.com/leanprover/elan/releases) · [Windows x64 压缩包](https://github.com/leanprover/elan/releases/download/v4.5.0/elan-x86_64-pc-windows-msvc.zip) |
| Lean 4 与 Lake | [Lean v4.35.0](https://github.com/leanprover/lean4/releases/tag/v4.35.0)，也可由 elan 安装 |
| Mathlib | [Mathlib v4.35.0](https://github.com/leanprover-community/mathlib4/tree/v4.35.0) |
| Lean REPL | [REPL v4.35.0](https://github.com/leanprover-community/repl/tree/v4.35.0) |

详细命令、安装位置、环境检查和常见问题见 [LEAN_SETUP.md](docs/LEAN_SETUP.md)。最终形式化结论以严格验证结果为准；编译成功或含 `sorry`/`admit` 的部分证明不代表验证通过。

## QQ 交流群

扫码加入 MathRaft 交流群，交流使用体验、数学研究和软件反馈。

<img src="assets/qq-group.jpg" alt="MathRaft QQ 交流群二维码" width="320" />

## 关于本仓库

本仓库发布产品介绍、独立演示图片、下载入口和依赖配置说明，**应用源码暂未公开**。软件基于 DeepSeek Harness 运行内核与原生界面，Lean 验证适配使用 Open Math Harness 的验证组件；第三方组件的许可证与声明随安装包提供。

**English:** A Windows desktop AI research assistant for mathematics, control theory, optimization and PDEs. Read papers, develop and review proofs, verify formalized statements with Lean, run numerical experiments, explore research branches, and prepare LaTeX/PDF manuscripts. This repository contains the product overview, screenshots, download links and dependency setup instructions.
