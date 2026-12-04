{pkgs, ...}: let
  catppuccinGtk = pkgs.catppuccin-gtk.override {
    accents = ["mauve"];
    variant = "mocha";
  };
in {
  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-mocha-mauve-standard";
      package = catppuccinGtk;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.catppuccin-papirus-folders.override {
        accent = "mauve";
        flavor = "mocha";
      };
    };
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
  };

  # Assets for libadwaita apps
  home.file.".config/gtk-4.0/assets" = {
    source = "${catppuccinGtk}/share/themes/catppuccin-mocha-mauve-standard/gtk-4.0/assets";
    recursive = true;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      gtk-theme = "catppuccin-mocha-mauve-standard";
      icon-theme = "Papirus-Dark";
      color-scheme = "prefer-dark";
      font-name = "JetBrainsMono Nerd Font 11";
    };
  };

  xfconf.settings = {
    xsettings = {
      "Net/ThemeName" = "catppuccin-mocha-mauve-standard";
      "Net/IconThemeName" = "Papirus-Dark";
      "Gtk/FontName" = "JetBrainsMono Nerd Font 11";
      "Net/EnableEventSounds" = 0;
    };
  };

  # Cursor applied system-wide
  home.pointerCursor = {
    enable = true;
    name = "catppuccin-mocha-dark-cursors";
    package = pkgs.catppuccin-cursors.mochaDark;
    size = 24;
    gtk.enable = true;
  };

  # Qt apps follow GTK theme
  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style = {
      name = "adwaita-dark";
      package = pkgs.adwaita-qt;
    };
  };
}
