function qqbuild
    if test (count $argv) -eq 0
        command qqbuild
        return $status
    end

    switch $argv[1]
        case setup listen '-h' '--help'
            command qqbuild $argv
            return $status
    end

    set -l escaped (string escape -- $argv)
    eval (string join ' ' -- $escaped)
    set -l build_status $status
    command qqbuild --notify $build_status -- $argv >/dev/null 2>&1
    return $build_status
end
