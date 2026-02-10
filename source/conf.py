# Configuration file for the Sphinx documentation builder.
#
# For the full list of built-in configuration values, see the documentation:
# https://www.sphinx-doc.org/en/master/usage/configuration.html

# -- Project information -----------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information

project = 'SPIRE 中文手册'
copyright = '2026, SPIFFE/SPIRE 社区'
author = 'SPIFFE/SPIRE 社区'
release = '1.0.0'

# -- General configuration ---------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#general-configuration

extensions = [
    'myst_parser',
    'sphinx.ext.autodoc',
    'sphinx.ext.viewcode',
    'sphinx.ext.intersphinx',
    'sphinx_copybutton',
    'sphinx_design',
    'sphinxcontrib.mermaid',
]

templates_path = ['_templates']
exclude_patterns = []

# 设置语言为简体中文
language = 'zh_CN'

# MyST parser 配置
myst_enable_extensions = [
    "amsmath",
    "colon_fence",
    "deflist",
    "dollarmath",
    "fieldlist",
    "html_admonition",
    "html_image",
    # "linkify",  # 需要 linkify-it-py 包，如需启用请安装: pip install linkify-it-py
    "replacements",
    "smartquotes",
    "strikethrough",
    "substitution",
    "tasklist",
]

# 支持的源文件后缀
source_suffix = {
    '.rst': 'restructuredtext',
    '.md': 'markdown',
}

# -- Options for HTML output -------------------------------------------------
# https://www.sphinx-doc.org/en/master/usage/configuration.html#options-for-html-output

html_theme = 'sphinx_rtd_theme'
html_static_path = ['_static']

# 主题选项
html_theme_options = {
    'navigation_depth': 4,
    'collapse_navigation': False,
    'sticky_navigation': True,
    'includehidden': True,
    'titles_only': False,
}

# 侧边栏配置
html_sidebars = {
    '**': [
        'globaltoc.html',
        'relations.html',
        'searchbox.html',
    ]
}

# Logo 和图标
# html_logo = '_static/spire_logo.png'
# html_favicon = '_static/favicon.ico'

# 复制按钮配置
copybutton_prompt_text = r">>> |\.\.\. |\$ |In \[\d*\]: | {2,5}\.\.\.: | {5,8}: "
copybutton_prompt_is_regexp = True

# Intersphinx 配置
intersphinx_mapping = {
    'python': ('https://docs.python.org/3', None),
}

# Mermaid 配置
mermaid_version = "10.6.1"

# 高亮配置 - 将 HCL 映射到 Terraform（Pygments 支持的最接近的语法）
from pygments.lexers import get_lexer_by_name, ClassNotFound

# 自定义词法器别名
highlight_language = 'text'

# 添加 HCL 语法高亮别名（使用 Terraform 语法）
from sphinx.highlighting import lexers
try:
    lexers['hcl'] = get_lexer_by_name('terraform')
except ClassNotFound:
    # 如果 terraform lexer 不可用，回退到 text
    pass

# 抑制未知词法器警告
suppress_warnings = ['misc.highlighting_failure']
