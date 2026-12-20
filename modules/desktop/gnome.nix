{ pkgs, ... }:

{
  # Disable the X11 session.
  services.xserver.enable = false;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Disable the gnome-software app.
  services.gnome.gnome-software.enable = false;

  environment.gnome.excludePackages = with pkgs; [
    simple-scan # Document scanner.
    yelp # Help app
    epiphany # Gnome web browser
    snapshot # Camera
    gnome-maps
    gnome-music
    gnome-connections
    gnome-weather
    gnome-extensions-app
    gnome-tour
    gnome-contacts
  ];

  # Additional programs and extensions.
  environment.systemPackages = with pkgs; [
    gnome-tweaks # Advance gnome options.
    newsflash # Libadwaita RSS reader.
    foliate # Libadwaita EPUB reader.
    gnome-extension-manager # Extension manager.
    gnomeExtensions.appindicator # Extension for hidden program icons.
    gnomeExtensions.caffeine # Extension for not disable screen saver in fullscreen.
  ];

}
