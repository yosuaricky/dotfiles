function upd --description "Update system, firmware, and CLI tools"
    echo (set_color --bold f9e2af)"===> Update system <==="(set_color normal)
    sudo pacman -Syu
    or return

    echo \n(set_color --bold fab387)"===> Update firmware <==="(set_color normal)
    fwupdmgr refresh --force
    and fwupdmgr update

    echo \n(set_color --bold a6e3a1)"===> Update rustup <==="(set_color normal)
    rustup update

    echo \n(set_color --bold 89b4fa)"===> Update uv <==="(set_color normal)
    uv tool upgrade --all

    echo \n(set_color --bold cba6f7)"===> Update tldr <==="(set_color normal)
    tldr --update
end
