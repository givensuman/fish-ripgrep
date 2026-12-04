set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

# Stand-ins that print how they were called, so no real tools are needed
for tool in rg
    printf '#!/bin/sh\necho "%s $*"\n' $tool >$tmp/bin/$tool
    chmod +x $tmp/bin/$tool
end
set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-ripgrep.fish
        $argv" 2>&1
end


@test "an update event leaves the plugin loaded" "$(run 'emit fish-ripgrep_update; functions -q rga; and echo yes')" = yes
@test "grep runs rg" "$(run 'set -g ripgrep_params --mine; grep x')" = "rg --mine x"

@test "uninstall removes what the plugin defined" "$(run 'emit fish-ripgrep_uninstall; for f in grep rgrep rga rgc rgf rgi rgl; functions -q $f; and echo $f; end' | string join ' ')" = ""

@test "non-interactive shells keep the real grep" "$(env HOME=$tmp/home fish --no-config -c "source $root/conf.d/fish-ripgrep.fish; functions grep | string match -q '*_fish_ripgrep_*'; or echo untouched")" = untouched

command rm -rf -- $tmp
