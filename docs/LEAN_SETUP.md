# Lean 依赖与 Windows 配置

MathRaft Harness 支持 Lean 形式化证明检查和最终严格验证。普通聊天、阅读文献和一般 Python 计算不需要安装 Lean；使用完整的 Lean 研究功能时，请准备下面的外部环境。

## 需要哪些依赖

| 组件 | 用途 | 获取方式 |
| --- | --- | --- |
| Git for Windows | 下载 Lean 项目及其依赖 | [Git 官方下载](https://git-scm.com/download/win) |
| elan | 管理匹配版本的 Lean 工具链 | [elan 官方发布页](https://github.com/leanprover/elan/releases) |
| Lean 4 与 Lake | 编译和检查 Lean 证明；Lake 管理项目依赖 | 由 elan 安装，[Lean 官方安装说明](https://lean-lang.org/install/) |
| Mathlib | 数学研究所需的定理与定义库 | [Mathlib 仓库](https://github.com/leanprover-community/mathlib4) |
| Lean REPL | 部分证明检查、交互分析与证明补全 | [REPL 仓库](https://github.com/leanprover-community/repl) |

Lean 的最终验证需要可用的 Lean 编译器和命题依赖；部分证明检查、分析与补全还需要匹配版本的 REPL。使用 `import Mathlib` 的项目需要完整 Mathlib 依赖及编译缓存。

本页固定版本示例为 **Lean 4.35.0、Mathlib v4.35.0、REPL v4.35.0**。演示中已有 Lean 项目使用这一 Lean/REPL 版本；下列 Mathlib 和 REPL 标签均来自各自官方仓库。已有项目以自己的 `lean-toolchain` 和依赖锁为准，不应直接替换为示例版本。

## 1. 确认软件数据目录与工作区

以下示例在 PowerShell 执行。将 `$MathRaftData` 改成软件**实际使用的 Data 目录**；将 `$LeanProject` 改成准备新建的非 C 盘研究目录。

```powershell
$MathRaftData = 'D:\MathRaftHarness\Data'
$LeanProject = 'D:\MathRaftResearch\LeanWorkspace'
$LeanToolchain = 'leanprover/lean4:v4.35.0'
```

工具链、Mathlib 和编译缓存可能占用数 GB 空间，请预留足够空间。以下步骤在新目录创建环境，不用于覆盖已有研究项目。

先安装 Git for Windows，重新打开 PowerShell 后确认：

```powershell
git --version
```

## 2. 安装 elan 和 Lean

下载 [elan v4.5.0 Windows x64](https://github.com/leanprover/elan/releases/download/v4.5.0/elan-x86_64-pc-windows-msvc.zip)。下列命令将 elan 安装在软件数据目录的 `tools\elan`，便于 MathRaft 检测，不修改系统 PATH。

```powershell
$ElanSetup = Join-Path $MathRaftData 'tools\elan-setup'
New-Item -ItemType Directory -Force -Path $ElanSetup | Out-Null

$ElanZip = Join-Path $ElanSetup 'elan-windows-x64.zip'
Invoke-WebRequest -Uri 'https://github.com/leanprover/elan/releases/download/v4.5.0/elan-x86_64-pc-windows-msvc.zip' -OutFile $ElanZip
Expand-Archive -LiteralPath $ElanZip -DestinationPath $ElanSetup -Force

$env:ELAN_HOME = Join-Path $MathRaftData 'tools\elan'
& (Join-Path $ElanSetup 'elan-init.exe') -y --no-modify-path --default-toolchain none
$env:PATH = (Join-Path $env:ELAN_HOME 'bin') + ';' + $env:PATH

elan toolchain install $LeanToolchain
elan run $LeanToolchain lean --version
```

这里的环境变量仅设置在当前 PowerShell 中。MathRaft 运行工具时会使用所选 Data 目录下的 `tools\elan`。以后在新 PowerShell 中继续配置，可先恢复：

```powershell
$env:ELAN_HOME = Join-Path $MathRaftData 'tools\elan'
$env:PATH = (Join-Path $env:ELAN_HOME 'bin') + ';' + $env:PATH
```

如果已经在默认位置 `$HOME\.elan` 安装 Lean，软件也会检查其中匹配的工具链。建议将大型依赖放在非 C 盘的软件数据目录中。

## 3. 创建带 Mathlib 的研究环境

下面的 `$LeanProject` 必须是尚未存在或为空的目录。Git、Lean、Mathlib 和 REPL 的下载需要能访问 GitHub。

```powershell
New-Item -ItemType Directory -Force -Path (Split-Path $LeanProject -Parent) | Out-Null
git clone --branch v4.35.0 --depth 1 https://github.com/leanprover-community/mathlib4.git $LeanProject
Set-Location $LeanProject

Get-Content .\lean-toolchain
lake env lean --version
lake exe cache get
```

`lean-toolchain` 应显示 `leanprover/lean4:v4.35.0`。`lake exe cache get` 获取与项目版本匹配的 Mathlib 编译缓存，减少首次本地编译时间；等待它成功完成后再开始验证。

## 4. 安装并构建匹配的 REPL

```powershell
git clone --branch v4.35.0 --depth 1 https://github.com/leanprover-community/repl.git (Join-Path $LeanProject 'repl')

Push-Location (Join-Path $LeanProject 'repl')
Get-Content .\lean-toolchain
lake build repl
Pop-Location

Test-Path (Join-Path $LeanProject 'repl\.lake\build\bin\repl.exe')
```

最后一条应返回 `True`。Mathlib 项目与 REPL 的 `lean-toolchain` 必须一致。

默认放置位置如下，软件可以直接检测：

```text
D:\MathRaftHarness\Data\
└─ tools\elan\toolchains\...\bin\lean.exe

D:\MathRaftResearch\LeanWorkspace\
├─ lean-toolchain
├─ lakefile.lean 或 lakefile.toml
├─ .lake\
└─ repl\
   ├─ lean-toolchain
   └─ .lake\build\bin\repl.exe
```

Lake 依赖形式的 REPL 也可以放在项目的 `.lake\packages\repl\.lake\build\bin\repl.exe`。如已有 REPL 放在其他目录，可在对话中提供其绝对路径，让助手配置对应项目。

## 5. 做一次环境检查

将本仓库的 [LeanQuickCheck.lean](../examples/LeanQuickCheck.lean) 下载到 `$LeanProject` 根目录：

```powershell
Set-Location $LeanProject
lake env lean .\LeanQuickCheck.lean
```

退出码为 0 表示这个示例文件的依赖和 Lean 编译环境可用。它只检查安装，不代表某篇论文已经完成形式化验证。

再检查 REPL 能否导入 Mathlib：

```powershell
@'
{"cmd":"import Mathlib\n#check Nat.add_comm"}

'@ | lake env .\repl\.lake\build\bin\repl.exe
```

预期输出包含 `Nat.add_comm` 的类型且没有导入错误。

## 6. 在 MathRaft 中开始验证

重新打开软件，选择 `$LeanProject` 为工作区，切换“基础数学”，在对话中说明要核验的命题和 Lean 文件，例如：

> 请检查这个工作区的 Lean 环境，并对 LeanQuickCheck.lean 中的 add_comm_demo 进行形式化验证。

助手会检测并准备项目环境，再使用指定命题进行核验。需要分析和补全部分证明时，应确认 REPL 检测正常。

最终形式化结论以严格验证结果为准：含 `sorry`/`admit` 的部分证明、单纯编译成功或某个局部引理通过，都不等于整个研究结论已通过验证。形式化结论对应实际表达的 Lean 命题和假设。

## 常见问题

| 提示或现象 | 处理方式 |
| --- | --- |
| 找不到 Lean | 核对软件实际 Data 目录和 `tools\elan` 的安装位置，并检查项目 `lean-toolchain` 所指定工具链已安装。 |
| 找不到 Mathlib / 缺少 `.olean` | 在正确项目目录运行 `lake exe cache get`，确认下载成功，随后用 `lake env lean` 检查。 |
| 找不到 REPL | 核对 `repl\.lake\build\bin\repl.exe` 存在；在 `repl` 目录执行 `lake build repl`。 |
| `.olean` 版本不匹配 | 对齐项目、Mathlib 与 REPL 的 Lean 版本，重新获取对应缓存并重建 REPL。 |
| 检测到多个 Lean 项目 | 在对话中明确指定需要使用的项目子目录。 |
| Windows 编译器或动态库错误 | 按实际错误核对 [Lean 官方 Windows 安装说明](https://lean-lang.org/install/)，补齐所缺组件后再构建。 |
| 下载超时 | 先确认 GitHub 网络可用，再重试对应下载；不要混用其他 Lean 版本的依赖文件。 |

## Official resources / English

- [Lean installation](https://lean-lang.org/install/)
- [elan releases](https://github.com/leanprover/elan/releases)
- [Mathlib setup](https://leanprover-community.github.io/get_started.html)
- [Lean REPL](https://github.com/leanprover-community/repl)

Install Git, elan, a matching Lean 4/Lake toolchain, Mathlib, and the Lean REPL for the full proof workflow. The pinned example uses version 4.35.0 throughout. Store the toolchain under the application's actual `Data\tools\elan` directory, open the Lean project in MathRaft, and ask for environment preparation and verification. Lean dependencies are external downloads and are not bundled in the Windows installer.
