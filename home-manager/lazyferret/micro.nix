{ pkgs, ... }: {
  # Micro text editor configuration.
  programs.micro = {
    enable = true;
    settings = {
      colorscheme = "one-dark";
      tabsize = 2;
      tabstospaces = true;
    };
  };

  xdg.desktopEntries.micro = {
    name = "micro";
    noDisplay = true;
  };


  home.packages = with pkgs; [
    wl-clipboard # Require for interfacing with the local system clipboard.
  ];
}
