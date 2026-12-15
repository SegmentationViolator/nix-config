{ inputs, self, ... }: {
    flake.hostModules.segmented-box = { pkgs, ... }: {
        imports = [
            inputs.bluevein.nixosModules.default

            self.nixosModules.systemd-boot

            self.nixosModules.bluetooth
            self.nixosModules.networking
            self.nixosModules.nvidia
            self.nixosModules.audio

            self.nixosModules.run0

            self.nixosModules.power-management

            self.userModules.ale.nixos
        ];

        boot = {
            kernelPackages = pkgs.linuxPackages_latest;

            binfmt.emulatedSystems = [
                "aarch64-linux"
                "riscv64-linux"
            ];
        };

        documentation.dev.enable = true;

        environment.systemPackages = with pkgs; [
            bat
            eza
            man-pages
            man-pages-posix
            ripgrep
        ];

        i18n.defaultLocale = "en_US.UTF-8";

        networking.hostName = "segmented-box";

        programs = {
            git.enable = true;
            gnupg.agent.enable = true;
            nh.enable = true;
        };

        services.bluevein.enable = true;

        time.timeZone = "Asia/Kolkata";

        nix.settings = {
            experimental-features = [
                "nix-command"
                "flakes"
            ];

            extra-platforms = [
                "aarch64-linux"
                "riscv64-linux"
            ];

            trusted-users = [ "@wheel" ];
        };

        system.stateVersion = "26.11";
    };
}
