{
  ...
}:
{
  xdg = {
    enable = true;
    mime.enable = true;
    mimeApps.enable = true;
    mimeApps.defaultApplications = {
      "application/pdf" = [ "org.kde.okular.desktop" ];
      "image/*" = [ "nomacs.desktop" ];
      "video/*" = [ "vlc.desktop" ];
      "audio/*" = [ "vlc.desktop" ];
      "inode/directory" = [ "org.kde.dolphin.desktop" ];
      "text/plain" = [ "org.gnome.TextEditor.desktop" ];
      "x-scheme-handler/https" = [ "firefox.desktop" ];
    };
    userDirs.enable = true;
    userDirs.createDirectories = true;
    userDirs.setSessionVariables = true;
    terminal-exec = {
      enable = true;
      settings = {
        default = [ "kitty.desktop" ];
      };
    };
    configFile."kdeglobals".text = ''
      [General]
      TerminalApplication=kitty
      TerminalService=kitty.desktop

      [KDE]
      ShowDeleteCommand=false

      [KShortcutsDialog Settings]
      Dialog Size=600,480

      [PreviewSettings]
      EnableRemoteFolderThumbnail=false
      MaximumRemoteSize=0
    '';
  };
}
