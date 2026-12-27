{
  inputs,
  den,
  ...
}: {
  den.aspects.homebrew.includes = [den.aspects.hammerspoon];

  den.aspects.homebrew.darwin = {config, ...}: {
    imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];

    # Manage Homebrew itself; nix-darwin manages the packages below.
    nix-homebrew = {
      enable = true;
      enableRosetta = true;
      user = config.system.primaryUser;
      mutableTaps = true;
    };

    homebrew = {
      enable = true;

      onActivation = {
        autoUpdate = false;
        upgrade = true;
        cleanup = "zap";
      };

      masApps = {
        KakaoTalk = 869223134;
        Across = 6444851827;
        Bitwarden = 1352778147;
        Pages = 361309726;
        Numbers = 361304891;
        Keynote = 361285480;
      };

      taps = [
        "anomalyco/tap"
        "postmelee/tap"
      ];

      brews = [
        "cue"
        "mole"
        "podman"
        "podman-compose"
        "rtk"
      ];

      casks = [
        "alhangeul"
        "aside"
        "batfi"
        "chatgpt"
        "claude"
        "claude-code@latest"
        "codex"
        "codexbar"
        "google-chrome"
        "herdr-app"
        "hex"
        "iina"
        "keka"
        "kekaexternalhelper"
        "logi-options+"
        "rex-app"
        "snapzy"
        "stats"
        "tailscale-app"
        "thaw@beta"
        "tinycast"
      ];
    };
  };
}
