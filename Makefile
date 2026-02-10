# SPIRE 中文手册 Makefile
# 使用 Sphinx 和 MyST 构建文档

SPHINXOPTS    ?=
SPHINXBUILD   ?= sphinx-build
SOURCEDIR     = source
BUILDDIR      = build

# 帮助信息
.PHONY: help
help:
	@echo "SPIRE 中文手册构建命令"
	@echo ""
	@echo "使用方法: make <目标>"
	@echo ""
	@echo "目标:"
	@echo "  install     安装依赖"
	@echo "  html        构建 HTML 文档"
	@echo "  pdf         构建 PDF 文档"
	@echo "  clean       清理构建产物"
	@echo "  serve       本地预览（端口 8000）"
	@echo "  livehtml    实时预览（自动刷新）"
	@echo "  check       检查链接和语法"
	@echo ""

# 安装依赖
.PHONY: install
install:
	pip install -r requirements.txt

# 创建虚拟环境并安装依赖
.PHONY: venv
venv:
	python3 -m venv .venv
	. .venv/bin/activate && pip install -r requirements.txt
	@echo ""
	@echo "虚拟环境已创建。使用以下命令激活："
	@echo "  source .venv/bin/activate"

# 构建 HTML
.PHONY: html
html:
	@$(SPHINXBUILD) -M html "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
	@echo ""
	@echo "HTML 文档已构建到 $(BUILDDIR)/html/"

# 构建 PDF（需要 LaTeX）
.PHONY: pdf
pdf:
	@$(SPHINXBUILD) -M latexpdf "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
	@echo ""
	@echo "PDF 文档已构建到 $(BUILDDIR)/latex/"

# 构建 EPUB
.PHONY: epub
epub:
	@$(SPHINXBUILD) -M epub "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)
	@echo ""
	@echo "EPUB 文档已构建到 $(BUILDDIR)/epub/"

# 清理
.PHONY: clean
clean:
	rm -rf $(BUILDDIR)
	@echo "已清理构建产物"

# 本地预览
.PHONY: serve
serve: html
	@echo "在 http://localhost:8000 启动预览服务器"
	@cd $(BUILDDIR)/html && python3 -m http.server 8000

# 实时预览（需要 sphinx-autobuild）
.PHONY: livehtml
livehtml:
	@which sphinx-autobuild > /dev/null || (echo "请安装 sphinx-autobuild: pip install sphinx-autobuild" && exit 1)
	sphinx-autobuild "$(SOURCEDIR)" "$(BUILDDIR)/html" $(SPHINXOPTS) $(O) \
		--port 8000 \
		--watch source

# 检查链接
.PHONY: linkcheck
linkcheck:
	@$(SPHINXBUILD) -M linkcheck "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) $(O)

# 检查文档
.PHONY: check
check:
	@$(SPHINXBUILD) -M dummy "$(SOURCEDIR)" "$(BUILDDIR)" $(SPHINXOPTS) -W $(O)
	@echo "文档检查通过"

# 构建所有格式
.PHONY: all
all: html pdf epub
	@echo "所有格式已构建完成"

# 默认目标
.DEFAULT_GOAL := html
