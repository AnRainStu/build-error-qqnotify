qqbuild() {
    if [[ $# -eq 0 ]]; then
        command qqbuild
        return $?
    fi

    case "$1" in
        setup|listen|-h|--help)
            command qqbuild "$@"
            return $?
            ;;
    esac

    local commandline build_status
    printf -v commandline '%q ' "$@"
    eval "$commandline"
    build_status=$?
    command qqbuild --notify "$build_status" -- "$@" >/dev/null 2>&1
    return "$build_status"
}
