# SPIRE 中文手册

本目录包含 SPIRE 的中文文档，使用 [Sphinx](https://www.sphinx-doc.org/) 和 [MyST Parser](https://myst-parser.readthedocs.io/) 构建。

## 目录结构

```
man/
├── Makefile              # 构建命令
├── README.md             # 本文件
├── requirements.txt      # Python 依赖
├── source/               # 文档源文件
│   ├── conf.py          # Sphinx 配置
│   ├── index.md         # 首页
│   ├── 1.overview/      # 概述
│   ├── 2.getting-started/ # 快速开始
│   ├── 3.architecture/  # 架构
│   ├── 4.server/        # Server 文档
│   ├── 5.agent/         # Agent 文档
│   ├── 6.plugins/       # 插件文档
│   ├── 7.development/   # 开发指南
│   ├── _static/         # 静态资源
│   └── _templates/      # 模板
└── build/               # 构建输出（gitignore）
```

## 快速开始

### 安装依赖

```bash
# 方式 1：直接安装
pip install -r requirements.txt

# 方式 2：使用虚拟环境（推荐）
make venv
source .venv/bin/activate
```

### 构建文档

```bash
# 构建 HTML
make html

# 本地预览
make serve
# 访问 http://localhost:8000

# 实时预览（修改后自动刷新）
pip install sphinx-autobuild
make livehtml
```

### 其他格式

```bash
# 构建 PDF（需要 LaTeX）
make pdf

# 构建 EPUB
make epub

# 构建所有格式
make all
```

## 文档编写指南

### MyST Markdown 语法

本项目使用 MyST Markdown 扩展语法，主要特性包括：

#### 目录树

```markdown
```{toctree}
:maxdepth: 2
:caption: 目录

chapter1
chapter2
```
```

#### 提示框

```markdown
:::{admonition} 标题
:class: tip

内容
:::
```

支持的 class：`note`, `tip`, `warning`, `danger`, `important`

#### 代码块

```markdown
```python
print("Hello, SPIRE!")
```
```

#### Mermaid 图表

```markdown
```{mermaid}
graph LR
    A --> B
```
```

#### 交叉引用

```markdown
参见 {doc}`other-page`
参见 {ref}`section-label`
```

### 文档规范

1. **文件命名**：使用小写字母和连字符，如 `getting-started.md`
2. **标题层级**：每个文件以一级标题开始
3. **代码示例**：提供可运行的代码示例
4. **配置示例**：使用 HCL 语法高亮
5. **图表**：使用 Mermaid 绘制架构图

### 添加新章节

1. 在 `source/` 下创建目录或文件
2. 在父目录的 `index.md` 的 `toctree` 中添加引用
3. 运行 `make html` 验证

## 贡献

欢迎贡献文档改进！请：

1. Fork 本仓库
2. 创建功能分支
3. 提交 Pull Request

## 许可

本文档采用与 SPIRE 项目相同的 [Apache 2.0 许可](../LICENSE)。
