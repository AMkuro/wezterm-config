# WezTerm Config

Personal WezTerm configuration, split out from the old combined
`wezterm-starship-config` repository.

This repository only manages:

```text
.config/wezterm/
```

Starship is managed separately in:

```text
https://github.com/AMkuro/starship-config
```

## Requirements

- WezTerm
- A Nerd Font compatible terminal font

This repository does not require sudo. Installing WezTerm itself depends on the
target device. Use an existing install, Nix user profile, Homebrew/Linuxbrew,
or another user-local install method when sudo is unavailable.

## Install Config

```bash
git clone https://github.com/AMkuro/wezterm-config.git
cd wezterm-config
./install.sh
```

Preview first:

```bash
./install.sh --dry-run
```

## License

MIT. See `LICENSE`.

