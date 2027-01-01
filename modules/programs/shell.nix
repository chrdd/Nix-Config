# Command line: git, tmux, zsh and zoxide.
{config, ...}: let
  inherit (config.flake.meta) owner;
in {
  flake.modules.nixos = {
    git = {
      programs.git = {
        enable = true;
        config = {
          user.name = owner.name;
          user.email = owner.email;
          init.defaultBranch = "main";
          pull.rebase = true;
        };
      };
    };

    tmux = {pkgs, ...}: {
      programs.tmux = {
        enable = true;
        extraConfig = ''
          set-option -sa terminal-overrides ",xterm*:Tc"
          set -g mouse on

          unbind C-bff
          set -g prefix C-Space
          bind C-Space send-prefix

          # Vim style pane selection
          bind h select-pane -L
          bind j select-pane -D
          bind k select-pane -U
          bind l select-pane -R

          # Start windows and panes at 1, not 0
          set -g base-index 1
          set -g pane-base-index 1
          set-window-option -g pane-base-index 1
          set-option -g renumber-windows on

          # Use Alt-arrow keys without prefix key to switch panes
          bind -n M-Left select-pane -L
          bind -n M-Right select-pane -R
          bind -n M-Up select-pane -U
          bind -n M-Down select-pane -D

          # Shift arrow to switch windows
          bind -n S-Left  previous-window
          bind -n S-Right next-window

          # Shift Alt vim keys to switch windows
          bind -n M-H previous-window
          bind -n M-L next-window

          set -g @plugin '${pkgs.tmuxPlugins.sensible}'
          set -g @plugin '${pkgs.tmuxPlugins.sensible}'


          # keybindings
          bind-key -T copy-mode-vi v send-keys -X begin-selection
          bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
          bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel

          bind '"' split-window -v -c "#{pane_current_path}"
          bind % split-window -h -c "#{pane_current_path}"
        '';
      };
    };

    zsh = {pkgs, ...}: {
      programs.zsh = {
        enable = true;
        autosuggestions.enable = true;
        enableCompletion = true;
        syntaxHighlighting.enable = true;
        ohMyZsh = {
          enable = true;
          plugins = ["git"];
          theme = "eastwood";
        };
      };
      users.defaultUserShell = pkgs.zsh;
    };

    zsh-extras = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        oh-my-zsh
        starship
        zsh-completions
        zsh-powerlevel10k
        zsh-syntax-highlighting
      ];
    };
  };

  flake.modules.homeManager = {
    zsh = {config, ...}: {
      programs.zsh = {
        enable = true;

        # compinit, autosuggestions, syntax highlighting and oh-my-zsh already
        # come from the system module (nixos zsh aspect). Leaving completion
        # on here would run compinit a second time and slow down shell startup.
        enableCompletion = false;

        # bindkey -e
        defaultKeymap = "emacs";

        # Same file as before, so your existing history carries over
        history = {
          path = "${config.home.homeDirectory}/.histfile";
          size = 10000;
          save = 10000;
        };
      };
    };

    zoxide = {
      programs.zoxide = {
        enable = true;
        enableZshIntegration = true; # replaces: eval "$(zoxide init zsh)"
      };
    };
  };
}
