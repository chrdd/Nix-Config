# Package groups.
{
  flake.modules.nixos = {
    # Mixers, equalizers and media-key helpers.
    audio-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        alsa-utils
        easyeffects
        jamesdsp
        pamixer
        pavucontrol
        playerctl
        wireplumber
      ];
    };

    # Everyday command line utilities.
    cli-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        bottom
        dos2unix
        dysk
        fetch
        fzf
        jq
        ncdu
        nota
        ranger
        ripgrep
        tldr
        unzip
      ];
    };

    # Mail and messaging clients.
    communication-apps = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        thunderbird
        zapzap
      ];
    };

    # More chat and mail clients.
    communication-extras = {
      pkgs,
      pkgs-stable,
      ...
    }: {
      environment.systemPackages = with pkgs; [
        element-desktop
        # pkgs-stable.discord
        protonmail-desktop
        signal-desktop
        tutanota-desktop
      ];
    };

    # Compilers, build tools and language runtimes.
    dev-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        cargo
        cmake
        expat
        gcc
        gnumake
        jdk17
        meson
        nodejs
        ocamlPackages.ssl
        pkg-config
        postman
        python3
      ];
    };

    # Screenshots, clipboard and input helpers for Wayland and X11.
    display-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        # flameshot
        # grim
        # grimblast
        # libnotify
        # slurp
        # sx
        # wl-clipboard
        # wlogout
        # wlr-randr
        # xbindkeys
        # xdotool
        # xorg.xinit
        # yad
      ];
    };

    # Nerd/CJK fonts, installed both as fonts and as packages (as before).
    fonts-extra = {pkgs, ...}: {
      fonts.packages = with pkgs; [
        fira-code
        # jetbrains-mono
        meslo-lgs-nf
        dejavu_fonts
        liberation_ttf
        font-awesome
        hackgen-nf-font
        udev-gothic-nf
        source-han-sans
        source-han-serif
      ];

      environment.systemPackages = with pkgs; [
        hackgen-nf-font
        source-han-sans
        source-han-serif
        udev-gothic-nf
      ];
    };

    # Game stores, Wine and Proton helpers.
    gaming-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        gogdl
        itch
        protonup-qt
        wineWow64Packages.waylandFull
        winetricks
      ];
    };

    # GL/Vulkan/Wayland/Qt libraries for building and running graphical software.
    graphics-libs = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        glew
        glfw
        glfw3-minecraft
        kdePackages.qtmultimedia
        kdePackages.qtwayland
        libGL
        libGLU
        libXrandr
        libglibutil
        libglvnd
        libva
        libvdpau
        mesa
        qt5.qtwayland
        wlroots
        xwayland
      ];
    };

    # Flashing, disk testing and scanner tools.
    hardware-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        caligula
        f3
        pineflash
        rpi-imager
        sane-backends
      ];
    };

    # Extra KDE applications and KWin scripts.
    kde-extras = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        kdePackages.krohnkite
        kdePackages.kwalletmanager
      ];
    };

    # Extras shared by the two laptops.
    laptop-apps = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        btop
        dig
        discord
        git
        mumble
        nixd
        powershell
        python315
        splix
        tailscale
        tmux
        vscodium
      ];
    };

    # Players, streaming/recording and file-sharing apps.
    media-apps = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        ffmpeg
        localsend
        obs-studio
        plex-desktop
        plexamp
        qbittorrent-enhanced
        strawberry
        vlc
      ];
    };

    # Audio/video/image tools and players.
    media-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        ffmpegthumbnailer
        fluent-reader
        imagemagick
        kdePackages.kasts
        mpv
        picard
        viewnior
        yt-dlp
      ];
    };

    # Network clients, file transfer and privacy tools.
    network-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        cifs-utils
        # deluged
        filezilla
        samba
        speedtest-cli
        sshfs
        tautulli
        tor
        tor-browser
        wireshark
      ];
    };

    # Inspecting and formatting Nix.
    nix-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        alejandra
        nix-diff
        nix-tree
        nvd
      ];
    };

    # Notes, flashcards and task apps.
    productivity-apps = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        anki
        obsidian
        ticktick
        todoist
        todoist-electron
      ];
    };

    # VNC/RDP clients, servers and screen sharing.
    remote-desktop-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        deskreen
        freerdp
        kdePackages.krfb
        wayvnc
        weylus
      ];
    };

    # Small tools every desktop wants around.
    system-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        fastfetch
        gh
        git-crypt
        gparted
        lsd
        nix-output-monitor
        openssl
        scrcpy
        smartmontools
        steam-run
        unrar
        wget
        zoxide
      ];
    };

    # Icon themes and theme switchers.
    theming = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        nwg-look
        papirus-icon-theme
      ];
    };

    # Virtual machine tooling, plus UEFI firmware descriptions where QEMU-based
    # tools expect to find them.
    vm-tools = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        qemu
        quickemu
        virtio-win
      ];

      # UEFI firmware support for virtual machines
      systemd.tmpfiles.rules = ["L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware"];
    };
  };
}
