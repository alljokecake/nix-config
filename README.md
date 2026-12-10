 My personal nix-config


```
~/nix-config
      ├── LICENSE
      ├── README.md
      ├── flake.lock
      ├── flake.nix
      └── modules
          ├── base.nix
          ├── dev
          │   ├── devshell.nix
          │   └── formatter.nix
          ├── flake-parts.nix
          ├── home
          │   └── applications
          │       └── programs
          │           ├── alacritty.nix
          │           ├── direnv.nix
          │           ├── fish.nix
          │           ├── git.nix
          │           ├── jujutsu.nix
          │           ├── neovim
          │           │   └── default.nix
          │           └── tmux
          │               ├── default.nix
          │               └── tmux.conf
          ├── hosts
          │   ├── homelab
          │   │   ├── _meta.nix
          │   │   └── default.nix
          │   ├── personal
          │   │   ├── _meta.nix
          │   │   └── default.nix
          │   └── work
          │       ├── _meta.nix
          │       └── default.nix
          ├── system
          │   ├── darwin
          │   │   ├── configuration.nix
          │   │   ├── determinate.nix
          │   │   ├── keyboard.nix
          │   │   ├── system-preferences.nix
          │   │   └── users.nix
          │   └── nixos
          │       ├── configuration.nix
          │       ├── containers.nix
          │       └── users.nix
          └── users
              ├── bee
              │   ├── _packages.nix
              │   ├── _profile.nix
              │   └── default.nix
              └── ilhan
                  ├── _packages.nix
                  ├── _profile.nix
                  └── default.nix
```

### Why [Determinate Nix](https://docs.determinate.systems/determinate-nix/)

- [Adds great special futures that I think should already be in upstream Nix](https://docs.determinate.systems/determinate-nix/#special-features)

- [The Daemon - Determinate Nixd](https://docs.determinate.systems/determinate-nix/determinate-nixd/)
    - [TLS Certificate handling](https://docs.determinate.systems/determinate-nix/determinate-nixd/#enterprise-certificate-management-macos)
    - [macOS upgrades won't break Nix](https://determinate.systems/blog/nix-survival-mode-on-macos/)
    - [Managed Garbage Collection](https://docs.determinate.systems/determinate-nix/determinate-nixd/#managed-garbage-collection)

#### Trade-offs / Downsides

- Closed-source daemon
- Dropped upstream support - which is fine imo ([Mixed opinions on this reddit discussion](https://www.reddit.com/r/NixOS/comments/1ndh3yd/dropping_upstream_nix_from_determinate_nix/))
- Corporate Control :(

### [home-manager](https://github.com/nix-community/home-manager)

### [nix-darwin](https://github.com/nix-darwin/nix-darwin)

### Helpful Resources

- https://github.com/Doc-Steve/dendritic-design-with-flake-parts
