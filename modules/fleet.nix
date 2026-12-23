{ inputs, yen, ... }:
let
  t = yen.types;
in
{
  imports = [ inputs.yen-std.modules.nixos ];

  # Evaluate user aspects inside standalone homes and collect their HM modules.
  yen.kinds.home.spawns.user = home: { ${home.user.name} = home.user; };
  yen.kinds.user.sinks.hm.intoParent.hm = {
    at = yen.at.parent yen.kinds.home;
    emit = { hm, ... }: yen.many hm;
  };

  # Additional fields for users.
  yen.kinds.user.fields = {
    fullName = t.str;
  };

  # Additional fields for hosts.
  yen.kinds.host.fields = {
    homeStateVersion = t.str;
    systemStateVersion = t.str;
  };

  # Defaults applied to every host.
  yen.aspects.base-os = {
    at = yen.kinds.host;
    nixos =
      { host, ... }:
      {
        system.stateVersion = host.systemStateVersion;

        # Allow unfree packages for all hosts.
        nixpkgs.config.allowUnfree = true;

        # Enable flakes.
        nix.settings.experimental-features = [
          "nix-command"
          "flakes"
        ];

        # Enable internet.
        networking.networkmanager.enable = true;

        # Set hostname.
        networking.hostName = host.name;

        # Locale settings.
        i18n.defaultLocale = "en_US.UTF-8";
        i18n.extraLocaleSettings = {
          LC_ADDRESS = "pt_BR.UTF-8";
          LC_IDENTIFICATION = "pt_BR.UTF-8";
          LC_MEASUREMENT = "pt_BR.UTF-8";
          LC_MONETARY = "pt_BR.UTF-8";
          LC_NAME = "pt_BR.UTF-8";
          LC_NUMERIC = "pt_BR.UTF-8";
          LC_PAPER = "pt_BR.UTF-8";
          LC_TELEPHONE = "pt_BR.UTF-8";
          LC_TIME = "pt_BR.UTF-8";
        };
      };
  };

  # Defaults applied to every user.
  yen.aspects.user-accounts = {
    at = yen.kinds.user;
    nixos = { user, ... }: {
      users.users.${user.name} = {
        isNormalUser = true;
        linger = true;
        extraGroups = user.groups;
      };
    };
    hm = { host, user, ... }: {
      home = {
        username = user.name;
        homeDirectory = "/home/${user.name}";
        stateVersion = host.homeStateVersion;
      };
    };
  };

  yen.user.lucas = {
    fullName = "Lucas Silva";
    email = "59456262+lucasshiva@users.noreply.github.com";
    groups = [ "wheel" ];
  };

  yen.host.astra = {
    system = yen.system.x86_64-linux;
    homeStateVersion = "26.11";
    systemStateVersion = "26.11";
    users = [ yen.user.lucas ];
  };

  # Also provides a standalone home for this host.
  yen.home.astra = {
    user = yen.user.lucas;
    on = yen.host.astra;
  };
}
