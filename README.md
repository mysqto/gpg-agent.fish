# gpg-agent.fish

Start gpg-agent quietly and keep `GPG_TTY` correct.

## Install

```fish
fisher install mysqto/gpg-agent.fish
```

## Why

Two small annoyances, once each:

- **Pinentry has no terminal.** Signing a commit fails with
  `Inappropriate ioctl for device` unless `GPG_TTY` is exported. This plugin
  sets it on every interactive shell, so it always matches the terminal you are
  actually sitting in.
- **Homebrew's gpg-agent is not always on `PATH`.** On Apple Silicon it lives in
  `/opt/homebrew/bin`, which some login shells miss. `start_gpg_agent` falls
  back to that path before giving up.

## Configuration

To stop the agent from starting automatically:

```fish
set -U gpg_agent_autostart 0
```

`start_gpg_agent` remains available to call by hand.

## Requirements

- fish 3.0+
- `gpg-agent`

## License

[MIT](LICENSE)
