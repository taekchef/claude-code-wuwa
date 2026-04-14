WUWA_LAUNCHER_BIN_DIR="${WUWA_LAUNCHER_BIN_DIR:-$HOME/.claude/bin}"

case ":$PATH:" in
    *":$WUWA_LAUNCHER_BIN_DIR:"*)
        ;;
    *)
        export PATH="$WUWA_LAUNCHER_BIN_DIR:$PATH"
        ;;
esac
