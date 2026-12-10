function port_exist_check() {
  if [[ 0 -eq $(sudo lsof -i:"$1" | grep -i -c "listen") ]]; then
    echo "$1 is not in use"
    sleep 1
  else
    echo "Warning: $1 is occupied"
    sudo lsof -i:"$1"
    echo "Will kill the occupied process in 5s"
    sleep 5
    sudo lsof -i:"$1" | awk '{print $2}' | grep -v "PID" | sudo xargs kill -9
    echo "Killed the occupied process"
    sleep 1
  fi
}

ssh() {
    command ssh "$@"
    local ret=$?

    if [[ -t 1 ]]; then
        # 恢复 Kitty Keyboard Protocol
        printf '\033[<99u'

        # 恢复 modifyOtherKeys
        printf '\033[>4;0m'

        # 关闭鼠标追踪
        printf '\033[?1000l'
        printf '\033[?1002l'
        printf '\033[?1003l'
        printf '\033[?1005l'
        printf '\033[?1006l'
        printf '\033[?1015l'
        printf '\033[?1016l'

        # 关闭焦点事件和括号粘贴模式
        printf '\033[?1004l'
        printf '\033[?2004l'

        # 退出备用屏幕
        printf '\033[?1049l'

        # 恢复光标及字符属性
        printf '\033[?25h\033[0m'

        # 恢复 TTY
        stty sane 2>/dev/null
    fi

    return "$ret"
}
