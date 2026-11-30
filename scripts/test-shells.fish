#!/usr/bin/env fish
# Cross-shell config tests: env vars, aliases, PATH precedence, reload.
# Requires bash, zsh, fish, mise. Fish cases need -i or config.fish is skipped.
# Usage: fish scripts/test-shells.fish ; exit code nonzero on any failure.

set -g failures 0

function assert_contains --argument-names label pattern output
    if echo $output | grep -q $pattern
        echo "PASS: $label"
    else
        set -g failures (math $failures + 1)
        echo "FAIL: $label — pattern '$pattern' not found in: $output"
    end
end

# subshell helper: run a command in $shell with EDITOR/BROWSER stripped
function probe --argument-names shell cmd
    env -u EDITOR -u BROWSER $shell -ic "$cmd" 2>/dev/null
end

for shell in bash zsh fish
    # env vars come from mise global [env], so this also proves mise activate works
    assert_contains "$shell env vars" '^nvim chromium' (probe $shell 'echo "$EDITOR $BROWSER"')

    # shared aliases.sh must stay in the bash∩fish subset
    set -l alias_probe
    if test $shell = fish
        set alias_probe (probe $shell 'type ll')
    else
        set alias_probe (probe $shell 'alias ll')
    end
    assert_contains "$shell alias ll" 'ls -lha --color' "$alias_probe"

    probe $shell reload >/dev/null 2>&1
    and echo "PASS: $shell reload"
    or begin
        set -g failures (math $failures + 1)
        echo "FAIL: $shell reload"
    end
end

# ~/.local/bin must win over /usr/bin on a clean PATH
set -l path_out (env PATH=/usr/bin:/bin bash -ic 'echo "$PATH"' 2>/dev/null | tr ':' '\n')
set -l local_i (printf '%s\n' $path_out | grep -n '\.local/bin' | cut -d: -f1 | head -1)
set -l usr_i (printf '%s\n' $path_out | grep -n '^/usr/bin$' | cut -d: -f1 | head -1)
if test -n "$local_i" -a -n "$usr_i" -a "$local_i" -lt "$usr_i"
    echo 'PASS: PATH precedence'
else
    set -g failures (math $failures + 1)
    echo "FAIL: PATH precedence — local=$local_i usr=$usr_i out=$path_out"
end

test $failures -eq 0
and echo 'All shell tests passed.'
or begin
    echo "$failures test(s) failed."
    exit 1
end
