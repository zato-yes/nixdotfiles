{inputs, config, lib, ...}:
{
imports =[inputs.nixFlatpak.homeManagerModules.nix-flatpak];
services.flatpak.packages = [
	"org.vinegarhq.Sober"
	"com.github.taiko2k.tauonmb"
	"org.prismlauncher.PrismLauncher"
	];

}


