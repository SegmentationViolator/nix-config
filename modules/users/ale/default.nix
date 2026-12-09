{ self, ... }: {
    flake.userModules.ale.nixos = { pkgs, ... }: {
        imports = [
            self.nixosModules.niri
            self.nixosModules.zsh
        ];

        users.users.ale = {
            isNormalUser = true;
            extraGroups = [ "networkmanager" "wheel" ];
            shell = pkgs.zsh;
        };
    };

    flake.userModules.ale.home = { config, pkgs, lib, ... }:
        {
            imports = [
                self.homeModules.agenix
                self.homeModules.direnv
                self.homeModules.gh
                self.homeModules.ghostty
                self.homeModules.noctalia
                self.homeModules.librewolf
                self.homeModules.stremio-service
                self.homeModules.zsh
            ];

            nix.package = pkgs.nix;

            home = {
                username = "ale";
                homeDirectory = "/home/ale";

                packages = with pkgs; [
                    devenv
                    fastfetch
                    nautilus
                    obs-studio
                    splayer-next
                    tor-browser
                    wl-clipboard
                    xdg-utils

                    font-awesome
                    monaspace
                    noto-fonts
                    noto-fonts-cjk-sans
                    noto-fonts-color-emoji
                ];

                stateVersion = "26.11";
            };

            fonts.fontconfig.enable = true;

            gtk = {
                enable = true;
                colorScheme = "dark";
                gtk4.theme = config.gtk.theme;

                iconTheme = {
                    name = "Papirus";
                    package = pkgs.papirus-icon-theme.override {
                        color = "red";
                    };
                };

                theme = {
                    name = "Colloid-Dark";
                    package = pkgs.colloid-gtk-theme;
                };
            };

            home.pointerCursor =
                let
                    getFrom = url: hash: name: {
                        inherit name;

                        enable = true;
                        dotIcons.enable = false;
                        gtk.enable = true;

                        size = 24;
                        package = pkgs.symlinkJoin {
                            inherit name;
                            paths = [ ];

                            postBuild = ''
                                mkdir -p $out/share/icons
                                ln -s ${pkgs.fetchzip { inherit url hash; }} $out/share/icons/${name}
                            '';
                        };
                    };
                in
                    getFrom
                        "https://github.com/SegmentationViolator/kafka-cursors/releases/download/v1.0/Kafka.tar.gz"
                        "sha256-9EKH8A66VrF20S9uSp9+e/qUfXOmBQF6GyycMFaWgiI="
                        "Kafka";

            home.preferXdgDirectories = true;

            dconf.settings = {
                "org/gnome/desktop/interface" = {
                    gtk-enable-primary-paste = true;
                };
            };

            programs = {
                ghostty.settings.font-family = "Monaspace Neon";

                git = {
                    enable = true;

                    settings = {
                        init.defaultBranch = "main";
                        user = {
                            name = "Segmentation Violator";
                            email = "segmentationviolator@proton.me";
                        };
                    };

                    signing = {
                        signByDefault = true;
                        key = "segmentationviolator@proton.me";
                    };
                };

                home-manager.enable = true;

                hyfetch = {
                    enable = true;

                    settings = {
                        preset = "transbian";
                        mode = "rgb";
                        light_dark = "dark";
                        lightness = 0.65;
                        backend = "fastfetch";
                        color_align = { mode = "horizontal"; };
                        pride_month_disable = false;
                    };
                };

                mpv = {
                    enable = true;

                    scripts = with pkgs.mpvScripts; [
                        modernz
                    ];

                    config = {
                        osc = false;
                    };
                };

                noctalia.settings.theme.templates.user.niri = {
                    input_path = ./niri.kdl;
                    output_path = "${config.xdg.configHome}/niri/config.kdl";
                };

                nix-index.enable = true;

                vesktop.enable = true;

                zoxide.enable = true;
            };

            systemd.user.startServices = "sd-switch";

            xdg = {
                enable = true;

                configFile = {
                    "autostart/com.stremio.service.desktop" = {
                        force = true;
                        text = "";
                    };

                    "wakatime/wakatime.cfg".text =
                        let
                            vault = pkgs.writeShellScript "wakatime-vault" ''
                                exec ${lib.getExe' pkgs.coreutils "cat"} "${config.age.secrets.wakatime.path}"
                            '';
                        in
                            ''
                                [settings]
                                api_url = https://hackatime.hackclub.com/api/hackatime/v1
                                api_key_vault_cmd = ${vault}
                                heartbeat_rate_limit_seconds = 30
                            '';
                };

                desktopEntries = {
                    bottom = {
                        name = "bottom";
                        noDisplay = true;
                    };

                    "dev.noctalia.Noctalia" = {
                        name = "Noctalia";
                        noDisplay = true;
                    };

                    tuned-gui = {
                        name = "tuned-gui";
                        noDisplay = true;
                    };
                };

                userDirs.enable = true;
            };
        };
}
