{ config, pkgs, ... }:

{
	programs.hyprland = {
		enable = true;
		withUWSM = true;
	};
	
	xdg.portal = {
		enable = true;
		extraPortals = with pkgs; [
			xdg-desktop-portal-hyprland
			xdg-desktop-portal-gtk
		];
	};

	# programs.dolphin.enable = true;

	security.polkit.enable = true;
	
	environment.systemPackages = with pkgs; [
		mako
		kdePackages.dolphin
		kdePackages.ark
		kdePackages.qtsvg
		file-roller
		wl-clipboard
		cliphist
		brightnessctl
		grim
		slurp
		playerctl
		kitty
		firefox
		uwsm
		hyprpolkitagent
		rofi
		hyprcursor
		hyprpaper
	];

	programs.dconf.enable = true;

	xdg.mime.defaultApplications = {
		"inode/directory" = "dolphin.desktop";
	};
	
	services.greetd = {
		enable = true;
		settings.default_session = {
			command = "${pkgs.tuigreet}/bin/tuigreet --time";
			user = "greeter";
		};
	};
}
