#!/bin/bash
#
# 终端色彩输出库 (echo-color.lib.sh)
# 
# 提供标准化的彩色输出函数，遵循 https://no-color.org/ 标准
# 支持语义化颜色分类，便于在脚本中提供清晰的用户反馈
# 
# 可用函数：
#   echo_success   - 绿色，成功信息
#   echo_error     - 红色，错误信息（输出到 stderr）
#   echo_warn      - 黄色，警告信息（输出到 stderr）
#   echo_info      - 青色，一般信息
#   echo_debug     - 品红，调试信息
#   echo_note      - 蓝色，提示说明
#   echo_reset     - 手动重置终端颜色
#
# 使用方式：
#   export BASH_LIB_PATH="$HOME/.local/lib/bashlib"
#   source "$BASH_LIB_PATH/echo-color.lib.sh"
# 
# 依赖条件：
#   - 支持 ANSI 转义序列的终端
#   - bash 4.0+
#
# 作者：jackiehank
# 版本：1.0

# =============================================================================
# 颜色检测与配置
# =============================================================================

# 检测是否应启用颜色
# 遵循 https://no-color.org/ 标准
# 检测条件：
#   - 标准输出是终端 ([[ -t 1]])
#   - 未设置 NO_COLOR 环境变量
#   - 终端类型不是 "dumb"
if [[ -t 1 ]] && [[ -z "${NO_COLOR:-}" ]] && [[ $TERM != "dumb" ]]; then
    # 启用 ANSI 颜色（标准 8 色，由终端主题适配）
    C_RESET='\033[0m'        # 重置所有样式
    C_SUCCESS='\033[0;32m'   # 绿色：成功、完成状态
    C_ERROR='\033[0;31m'     # 红色：错误、失败状态
    C_WARN='\033[1;33m'      # 亮黄：警告、注意信息
    C_INFO='\033[0;36m'      # 青色：一般信息（比蓝色在浅色背景更安全）
    C_DEBUG='\033[0;35m'     # 品红：调试信息
    C_NOTE='\033[0;34m'      # 蓝色：提示、说明文字
    C_DEFAULT='\033[0;37m'   # 白色/默认强调（谨慎使用）
else
    # 禁用颜色（用于管道、重定向或明确要求无颜色时）
    C_RESET=''
    C_SUCCESS=''
    C_ERROR=''
    C_WARN=''
    C_INFO=''
    C_DEBUG=''
    C_NOTE=''
    C_DEFAULT=''
fi

# =============================================================================
# 语义化输出函数
# =============================================================================

# @function echo_success
# @desc 输出成功信息（绿色）
# @param $@ 要输出的消息内容
# @stdout 彩色成功消息
# @example echo_success "操作已完成"
echo_success() {
    echo -e "${C_SUCCESS}$*${C_RESET}"
}

# @function echo_error  
# @desc 输出错误信息（红色），输出到 stderr
# @param $@ 要输出的错误消息
# @stderr 彩色错误消息
# @example echo_error "文件未找到"
echo_error() {
    echo -e "${C_ERROR}$*${C_RESET}" >&2
}

# @function echo_warn
# @desc 输出警告信息（亮黄色），输出到 stderr
# @param $@ 要输出的警告消息
# @stderr 彩色警告消息  
# @example echo_warn "磁盘空间不足"
echo_warn() {
    echo -e "${C_WARN}$*${C_RESET}" >&2
}

# @function echo_info
# @desc 输出一般信息（青色）
# @param $@ 要输出的信息内容
# @stdout 彩色信息消息
# @example echo_info "正在处理文件..."
echo_info() {
    echo -e "${C_INFO}$*${C_RESET}"
}

# @function echo_debug
# @desc 输出调试信息（品红色）
# @param $@ 要输出的调试信息
# @stdout 彩色调试消息
# @example echo_debug "变量值: $value"
echo_debug() {
    echo -e "${C_DEBUG}$*${C_RESET}"
}

# @function echo_note
# @desc 输出提示说明信息（蓝色）
# @param $@ 要输出的提示内容
# @stdout 彩色提示消息
# @example echo_note "请确保网络连接正常"
echo_note() {
    echo -e "${C_NOTE}$*${C_RESET}"
}

# @function echo_reset
# @desc 手动重置终端颜色（一般不需要，但提供以防手动控制）
# @stdout ANSI 重置序列
# @note 通常在需要手动控制颜色重置时使用
echo_reset() {
    echo -en "${C_RESET}"
}

# =============================================================================
# 库保护机制
# =============================================================================

# 防止直接执行此库文件
# 如果此文件被直接执行而非被 source 引入，则报错退出
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    echo "错误：这是一个库文件，请使用 source 命令引入，不要直接执行" >&2
    echo "正确用法: source $(basename "$0")" >&2
    exit 1
fi
