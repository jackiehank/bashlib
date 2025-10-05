# BashLib

个人使用的 Bash 脚本工具库集合。

## 可用库

- `echo-color.lib.sh` - 终端色彩输出函数

## 使用方式

### 方式一：直接使用

1. 克隆或下载仓库到本地目录：
```bash
git clone https://github.com/jackiehank/bashlib.git ~/.local/lib/bashlib
```

2. 在脚本中设置环境变量并加载库：
```bash
export BASH_LIB_PATH="$HOME/.local/lib/bashlib"
source "$BASH_LIB_PATH/echo-color.lib.sh"
```

3. 更新时重新拉取：
```bash
cd "$BASH_LIB_PATH"
git pull origin main
```

### 方式二：作为 Git 子模块使用

1. 在你的项目中添加子模块：
```bash
git submodule add https://github.com/jackiehank/bashlib.git lib/bashlib
```

2. 在脚本中加载需要的库：
```bash
export BASH_LIB_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/lib/bashlib"
source "$BASH_LIB_PATH/echo-color.lib.sh"
```

#### 子模块更新

当 bashlib 有更新时，在你的项目目录中：
```bash
# 进入子模块目录并拉取更新
cd lib/bashlib && git pull origin main

# 或在主项目中直接更新子模块
git submodule update --remote lib/bashlib

# 提交子模块更新
git add lib/bashlib
git commit -m "更新 bashlib 到最新版本"
```

#### 克隆包含子模块的项目

如果克隆一个已经包含此子模块的项目：
```bash
# 一次性克隆主项目和所有子模块
git clone --recurse-submodules https://github.com/yourusername/your-project.git

# 或克隆后初始化子模块
git clone https://github.com/yourusername/your-project.git
cd your-project
git submodule update --init
```

## 要求

- Bash 4.0+
- 支持 ANSI 颜色的终端

## 许可证

MIT License