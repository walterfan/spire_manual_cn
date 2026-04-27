# 快速开始

```{toctree}
:maxdepth: 2

installation
quickstart
first-workload
```

## 概述

本章节将帮助您快速开始使用 SPIRE。

## 前置条件

- Linux、macOS 或 Windows 系统
- 网络连接（下载 SPIRE）
- root/管理员权限（某些操作）

## 获取 SPIRE

### 预编译版本

从 GitHub Releases 下载：

```bash
# 下载最新版本
curl -LO https://github.com/spiffe/spire/releases/download/v1.x.x/spire-1.x.x-linux-amd64-musl.tar.gz

# 解压
tar -xzf spire-1.x.x-linux-amd64-musl.tar.gz

# 进入目录
cd spire-1.x.x
```

### 容器镜像

```bash
# SPIRE Server
docker pull ghcr.io/spiffe/spire-server:latest

# SPIRE Agent
docker pull ghcr.io/spiffe/spire-agent:latest
```

### 从源码构建

```bash
git clone https://github.com/spiffe/spire.git
cd spire
make build
```

## 快速验证

```bash
# 检查版本
./bin/spire-server --version
./bin/spire-agent --version
```

## 下一步

- {doc}`/2.getting-started/installation` - 详细安装说明
- {doc}`/2.getting-started/quickstart` - 5 分钟快速上手
- {doc}`/2.getting-started/first-workload` - 配置第一个工作负载
