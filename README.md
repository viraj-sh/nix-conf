# NixOS Configuration

A modular, flake-based NixOS configuration designed to manage multiple hosts from a single repository.

## Hosts

- **Desktop** – Primary workstation configuration.

Additional hosts, including a laptop and server, will be added as the configuration evolves.

## Features

- Flake-based configuration with centralized dependency management.
- Modular NixOS and Home Manager configurations.
- Host-specific system configurations.
- Declarative application and user environment management.
- Separated system, home, and application configurations.
- Reusable scripts and application configurations.

## Docker

Docker Compose services are maintained independently under `docker/` and are not managed through the Nix configuration. Each service can be managed separately using Docker Compose.

## Usage

Apply the desktop configuration:

```bash
sudo nixos-rebuild switch --flake .#desktop
```

Update flake inputs:

```bash
nix flake update
```

## Notes

This is a personal configuration, rebuilt from scratch with an emphasis on modularity, maintainability, and multi-host support. The repository will continue to evolve as additional hosts and configurations are introduced.
