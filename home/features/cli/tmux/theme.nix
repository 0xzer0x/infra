{ config, lib, ... }:

with lib;
let
  cfg = config.features.cli.tmux;
  inherit (config.lib.colorscheme) palette;
  fallbackIcon = "";
  icons = {
    alacritty = "";
    ansible = "󱂚";
    aws = "";
    bash = "";
    bat = "󰦨";
    btop = "";
    cargo = "";
    clang = "";
    cmake = "";
    crontab = "";
    curl = "󰖟";
    docker = "";
    fdisk = "";
    fish = "";
    gcc = "";
    gcloud = "";
    gdb = "";
    gh = "";
    ghostty = "";
    git = "";
    gitlab = "";
    gnome-terminal = "";
    go = "";
    gpg = "";
    helm = "󱃾";
    htop = "";
    k9s = "󱃾";
    kubectl = "󱃾";
    lazydocker = "";
    lazygit = "󰊢";
    lf = "";
    lfcd = "";
    lldb = "";
    lvim = "";
    make = "";
    mongo = "";
    mysql = "";
    nano = "";
    nginx = "";
    node = "";
    npm = "";
    nvim = "";
    openssl = "";
    parted = "";
    ping = "";
    pip = "";
    pip3 = "";
    psql = "";
    python = "";
    python3 = "";
    "python3.14" = "";
    redis = "";
    rsync = "";
    rustc = "";
    rustup = "";
    sqlite = "";
    ssh = "󰣀";
    scp = "󰣀";
    sudo = "󰒘";
    sudoedit = "󱆠";
    systemctl = "";
    terraform = "󱁢";
    tmux = "";
    top = "";
    unzip = "";
    vi = "";
    vim = "";
    virtualbox = "";
    wget = "";
    yarn = "";
    yazi = "";
    zip = "";
    zsh = "";
    podman = "";
    nvtop = "";
    kubecolor = "󱃾";
    chezmoi = "";
    man = "󰈙";
    buildah = "";
    flatpak = "󰏗";
    cat = "󰦨";
    task = "";
    watch = "󰈈";
    ffmpeg = "󱜀";
    ttyper = "󰌌";
    find = "";
    fd = "";
    fastfetch = "";
    nix = "";
    nom = "";
    nvd = "";
    dix = "";
    nh = "";
    nix-collect-garbage = "";
    nixos-rebuild = "󱑞";
    nix-locate = "";
    uv = "";
    kind = "󱃾";
    limactl = "";
    gopass = "󰟵";
    pi = "";
  };
  iconTable = concatStringsSep "" (
    mapAttrsToList (cmd: icon: "#{?#{==:#{pane_current_command},${cmd}},${icon},}") icons
  );
  # NOTE: Powerline window entry: empty text block, then number block with "<name>(#<index>)"
  mkWindowFormat =
    {
      text,
      number,
      label,
    }:
    concatStrings [
      "#[fg=#{@color_foreground},bg=#{@color_${text}}]#[fg=#{@color_dark_background}]#[none]"
      "#[bg=#{@color_${number}},fg=#{@color_${text}}]"
      "#[fg=#{@color_darker_background},bg=#{@color_${number}}] ${label}"
      "#[fg=#{@color_dark_background},reverse]#[none]"
    ];
in
{
  config = mkIf cfg.enable {
    # NOTE: Before the main configuration, which uses the color options
    programs.tmux.extraConfig = mkBefore ''
      # NOTE: Palette roles as #{@color_<role>} options
      ${concatStrings (mapAttrsToList (role: color: "set -g @color_${role} \"${color}\"\n") palette)}
      # NOTE: Prepend window name with nerd font icon
      set -g automatic-rename on
      set -g automatic-rename-format "#{?pane_in_mode,[tmux],#{?${iconTable},${iconTable},${fallbackIcon}} #{pane_current_command}}#{?pane_dead,[dead],}"

      set -gF status-style "bg=#{@color_dark_background},fg=#{@color_foreground}"
      set -gF pane-border-style "fg=#{@color_dark_foreground}"
      set -gF pane-active-border-style "##{?pane_synchronized,fg=#{@color_purple},fg=#{@color_bright_blue}}"
      set -gF mode-style "bg=#{@color_lighter_background},bold"
      set -gF clock-mode-colour "#{@color_blue}"
      set -gF popup-style "bg=#{@color_background},fg=#{@color_foreground}"
      set -gF popup-border-style "fg=#{@color_selection}"
      set -gF menu-selected-style "fg=#{@color_foreground},bold,bg=#{@color_dark_foreground}"
      set -gF window-status-activity-style "bg=#{@color_bright_blue},fg=#{@color_darker_background}"
      set -gF window-status-bell-style "bg=#{@color_yellow},fg=#{@color_darker_background}"

      set -g window-status-format "${
        mkWindowFormat {
          text = "lighter_background";
          number = "dark_foreground";
          label = "#W(###I) ";
        }
      }"
      set -g window-status-current-format "${
        mkWindowFormat {
          text = "selection";
          number = "green";
          label = "#W(###I#{?window_zoomed_flag,#, ,}#{?pane_synchronized,#, ,}) ";
        }
      }"
    '';
  };
}
