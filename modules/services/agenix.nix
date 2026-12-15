_: {
    flake.homeModules.agenix = { config, ... }: {
        age = {
            identityPaths = [
                "${config.home.homeDirectory}/.config/agenix/identity"
            ];

            secretsDir = "${config.home.homeDirectory}/.secrets";
            secrets.wakatime.file = ../../secrets/wakatime.age;
        };
    };
}
