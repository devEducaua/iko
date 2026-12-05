
local home = os.getenv("HOME");
local prefix = home.."/.local"

repositories = {
    ["mew"] = {
        url = "https://codeberg.org/sewn/mew",
    },
    ["nvim"] = {
        url = "https://github.com/neovim/neovim",
        args = {
            flags = "-CMAKE_BUILD_TYPE=Release"
        }
    },
    ["suckless"] = {
        base = true,
        url = "https://git.suckless.org/",
    }
}

systems = {
    ["make"] = {
        build_cmd = function(args)
            os.execute("make "..args.flags);
        end,
        install_cmd = function()
            os.execute("make install PREFIX="..prefix);
        end,
        uninstall_cmd = function()
            os.execute("make uninstall PREFIX="..prefix);
        end,
        root_markers = {"Makefile", "makefile", "config.mk"}
    },
    ["meson"] = {
        build_cmd = function(args)
            os.execute("meson setup "..args.flags.." --prefix "..prefix.." build");
            os.execute("meson compile -C build");
        end,
        install_cmd = function()
            os.execute("meson install -C build");
        end,
        uninstall_cmd = function()
            os.execute("ninja uninstall -C build");
        end,
        root_markers = {"meson.build", "meson_options.txt"}

    }
}

packages = {
    "mew",
    -- "nvim",
   ["dmenu"] = {
        base = "suckless",
        path = "dmenu"
    }
}

