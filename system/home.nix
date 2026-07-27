{ wakatime-ls, pkgs, ... }:
{
  environment.systemPackages = with pkgs.unstable; [
    # CLI Tools
    starship
    kitty
    any-nix-shell

    eza
    yazi
    zoxide
    bat
    ripgrep
    fzf
    fd
    dysk
    dust
    xxd
    file
    exiftool
    fastfetch
    btop
    ffmpeg
    kew
    graphicsmagick
    tealdeer

    zip
    unzip
    unrar

    inetutils
    nmap
    dig
    qbittorrent
    wget
    lazygit
    git
    gh

    # IDE
    helix
    vscode
    arduino-ide
    simulide
    cloc

    # home
    firefox
    libreoffice
    audacity

    godot
    # luanti-client
    prismlauncher
    (retroarch.withCores (cores: with cores; [
      mgba
    ]))

    # Art
    # aseprite
    # krita
    # inkscape
    # blender
    # blockbench
    # freecad

    # prusa-slicer
    # lmms

    # Libraries, environments and build systems
    # wakatime-ls.packages.${pkgs.stdenv.hostPlatform.system}.default
    # gnumake gdb

    # clang clang-tools pkgconf
    # kdePackages.qtdeclarative
    # rustup
    # zig zls
    # bun typescript-language-server
    # javaPackages.compiler.openjdk25 maven jdt-language-server
    # lua54Packages.lua lua-language-server
    bash-language-server
    # nil
    (python3.withPackages (ps: with ps; [ numpy ])) pyright

    # steam-run
    # appimage-run

    # opencode
  ];

  environment.sessionVariables = {
    JAVA_HOME = "${pkgs.javaPackages.compiler.openjdk25}";
  };

  services.ollama = {
    enable = true;
    package = pkgs.unstable.ollama;
  };

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = with pkgs.unstable.obs-studio-plugins; [
      obs-multi-rtmp
      advanced-scene-switcher
      obs-move-transition
      obs-source-record
    ];
    package = pkgs.unstable.obs-studio;
  };

  services.printing.enable = true;
  services.udisks2.enable = true;
  programs.steam.enable = true;
  services.flatpak.enable = true;
  virtualisation.docker.enable = true;

  services.kanata = {
    enable = true;
    keyboards = {
      internalKeyboard = {
        devices = [
          "/dev/input/by-path/platform-i8042-serio-0-event-kbd"
        ];
        configFile = ./kanata.kbd;
      };
    };
    package = pkgs.unstable.kanata;
  };

  services.udev.packages = [ 
    pkgs.unstable.platformio-core.udev
  ];

  # Some fonts
  fonts.packages = with pkgs.unstable.nerd-fonts; [
    pkgs.commit-mono
    commit-mono
    profont
  ];

  # Shells
  users.users.infinitecoder.shell = "/home/infinitecoder/.dotfiles/xonsh/venv/bin/xonsh";
}
