# NixOS Configuration

Personal NixOS and Home Manager configuration for the `potato` system.

## Usage

Apply the NixOS configuration:

```bash
sudo nixos-rebuild switch --flake .#potato
```

Apply the Home Manager configuration:

```bash
home-manager switch --flake .#alex
```

## Aliases

| Alias | Command |
| --- | --- |
| `rb` | Rebuild and switch the NixOS system |
| `upd` | Update flake inputs |
| `upg` | Upgrade and switch the NixOS system |
| `hms` | Switch the Home Manager configuration |
