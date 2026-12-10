{ config, pkgs, lib, ... }:

{
  xdg = {
    userDirs = {
      enable = true;

      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      publicShare = "${config.home.homeDirectory}/Public";
      templates = "${config.home.homeDirectory}/Templates";
      videos = "${config.home.homeDirectory}/Videos";
      projects = null;
	  
      extraConfig = {
        XDG_SCREENSHOTS_DIR = "${config.home.homeDirectory}/Pictures/screenshots";
        XDG_RECORDINGS_DIR = "${config.home.homeDirectory}/Videos/recordings";
      };

      createDirectories = true;
    };

    # mimeApps = {
    #   enable = true;
    #   defaultApplications = {
    #     "text/html" = "org.qutebrowser.qutebrowser.desktop";
    #     "x-scheme-handler/http" = "org.qutebrowser.qutebrowser.desktop";
    #     "x-scheme-handler/https" = "org.qutebrowser.qutebrowser.desktop";
    #     "x-scheme-handler/about" = "org.qutebrowser.qutebrowser.desktop";
    #     "x-scheme-handler/unknown" = "org.qutebrowser.qutebrowser.desktop";
    #   };
    # };

    configFile = {
      # "autostart/nm-applet.desktop".text = ''
      # 	    [Desktop Entry]
      # 	    Hidden=true
      # 	  '';	
      # "autostart/blueman.desktop".text = ''
      #     	[Desktop Entry]
      #     	Hidden=true
      #   '';
      "autostart/OpenRGB.desktop".text = ''
     		[Desktop Entry]
		    Hidden=true
        '';
      "Kvantum/rose-pine-iris".source =
          "${pkgs.rose-pine-kvantum}/share/Kvantum/themes/rose-pine-iris";
    };
    # solo i colori, senza gtk.enable: settings.ini lo gestisce nwg-look
 	configFile."gtk-3.0/gtk.css".text = ''
    @define-color window_bg_color #191724;
    @define-color window_fg_color #e0def4;
    @define-color view_bg_color #1f1d2e;
    @define-color view_fg_color #e0def4;
    @define-color headerbar_bg_color #1f1d2e;
    @define-color headerbar_fg_color #e0def4;
    @define-color card_bg_color #26233a;
    @define-color card_fg_color #e0def4;
    @define-color popover_bg_color #26233a;
    @define-color popover_fg_color #e0def4;
    @define-color sidebar_bg_color #1f1d2e;
    @define-color sidebar_fg_color #e0def4;
    @define-color accent_bg_color #c4a7e7;
    @define-color accent_color #c4a7e7;
    @define-color accent_fg_color #191724;
    @define-color destructive_bg_color #eb6f92;
    @define-color destructive_fg_color #191724;
    @define-color warning_bg_color #f6c177;
    @define-color success_bg_color #9ccfd8;
    '';
    configFile."gtk-4.0/gtk.css".source = config.xdg.configFile."gtk-3.0/gtk.css".source;
  };

  # home.file.".local/share/applications/wlctl.desktop".text = ''
  #   [Desktop Entry]
  #   Type=Application
  #   Name=WiFi
  #   Comment=Gestisci le connessioni WiFi
  #   Exec=kitty --title=wlctl -e wlctl
  #   Icon=network-wireless
  #   Terminal=false
  #   Categories=Network;
  # '';
}
