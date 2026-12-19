hl.config({
    dwindle = {
        preserve_split = true,
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
    cursor = {
        no_hardware_cursors = 1,
        no_break_fs_vrr = 1,
    },
    misc = {
        force_default_wallpaper = 0,
        disable_splash_rendering = true,
        col = {
            splash = CACHYLGREEN,
        },
        middle_click_paste = false,
        enable_swallow = true,
        swallow_regex = "(kitty|ghostty|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal)",
    },
    render = {
        direct_scanout = 2,
        -- Use the option below if you find games constantly black screening for a couple seconds whenever direct scanout enables/disables
        non_shader_cm = 0,
    },
    xwayland = {
        force_zero_scaling = true
    },
    debug = {
        vfr = true
    }
})
