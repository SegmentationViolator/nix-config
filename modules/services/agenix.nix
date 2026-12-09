_: {
    flake.homeModules.agenix = { config, ... }: {
        age.identityPaths = [
            "${config.home.homeDirectory}/.config/agenix/identity"
        ];

        age.secrets.wakatime = {
            file = ../../secrets/wakatime.age;
            path = "${config.xdg.configHome}/wakatime/wakatime.key";
        };
    };
}
