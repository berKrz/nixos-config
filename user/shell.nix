{ configDir, ... }: {
  # Shell
  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 50000;
      save = 50000;
      ignoreDups = true;
      ignoreSpace = true;
    };

    shellAliases = {
      # Rebuild System
      nrs = "sudo nixos-rebuild switch --flake ${configDir}";
      nfu = "nix flake update --flake ${configDir}";
      nfc = "nix flake check ${configDir}";

      # Git
      gs = "git status";
      ga = "git add";
      gcm = "git commit -m";
      gp = "git push";
      gr = "git restore";
      grs = "git restore --staged";

      la = "ls -la";
      lh = "ls -lh";

      ff = "fastfetch";
      # Trailing space: expand aliases after sudo
      sudo = "sudo ";
    };

    initContent = ''
      # Rerun the previous command with sudo (aliases can't use !!)
      function please() {
        local cmd=$(fc -ln -1)
        eval "sudo $cmd"
      }

      function rice() {
          kitty --detach lavat -c 0000FF -k FF00FF -G -g
          kitty --detach cmatrix -C magenta -b
          kitty --detach cbonsai -l -i -k 165,23,200,30
          asciiquarium
        }

      function maya() {
        if [ -f /.distrobox ] || [ -n "$DISTROBOX_ENTER_PATH" ]; then
          QT_QPA_PLATFORM=xcb /usr/local/bin/maya "$@"
          return
        fi
        nohup distrobox enter --name maya -- bash -c '
          cd /opt/Autodesk/AdskLicensing/13.3.1.9694/AdskLicensingService/
          sudo ./AdskLicensingService &>/dev/null &
          sleep 2
          QT_QPA_PLATFORM=xcb /usr/local/bin/maya
        ' </dev/null &>/dev/null &
        disown $!
      }

      pokeget random --hide-name
    '';
  };

  # Terminal emulator
  programs.kitty = {
    enable = true;

    font = {
      name = "Noto Sans Mono";
      size = 12;
    };

    settings = {
      window_padding_width = 8;
      confirm_os_window_close = 0;
    };

    keybindings = {
      "ctrl+shift+t" = "new_tab_with_cwd";
      "ctrl+shift+n" = "new_os_window_with_cwd";
    };
  };
}
