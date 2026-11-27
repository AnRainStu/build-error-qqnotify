qqbuild() {
    if [[ $# -eq 0 || "$1" == "setup" || "$1" == "-h" || "$1" == "--help" ]]; then
        command qqbuild "$@"
        return $?
    fi

    local build_status
    "$@"
    build_status=$?
    command qqbuild --notify "$build_status" -- "$@"
    return "$build_status"
}
