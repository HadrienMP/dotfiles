{ config, pkgs, lib, ... }:

{
  home.username = "h";
  home.homeDirectory = "/home/h";

  home.packages = with pkgs; [
    _1password-cli
    _1password-gui
    audacity
    chromium
    deluge
    gimp
    inkscape
    insomnia
    kooha
    libreoffice-stable
    proton-vpn
    pulseaudio
    pulseaudio-ctl
    rhythmbox
    signal-desktop
    sysstat # for tmux cpu
  ];


  programs.ssh.settings."*" = {
    IdentityAgent = "~/.1password/agent.sock";
  };
}
