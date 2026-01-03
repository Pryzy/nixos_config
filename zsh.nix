{ config, pkgs, ... }:
{
  # Install and configure zsh
  environment.systemPackages = with pkgs; [ pure-prompt ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch";
      g = "git";
    };

    histSize = 10000;
    histFile = "$HOME/.zsh_history";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
    ];

    promptInit = ''
      autoload -U promptinit; promptinit
      prompt pure
    '';

    ohMyZsh = {
      enable = true;
      plugins = [
        "git"
        "z"
      ];
    };
  };

  # Prevent the new user dialog in zsh
  system.userActivationScripts.zshrc = "touch .zshrc";
	
  users.extraUsers.ryzy = {
    shell = pkgs.zsh;
  };
}
