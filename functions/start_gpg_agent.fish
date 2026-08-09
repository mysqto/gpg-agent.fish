function start_gpg_agent -d "start gpg-agent silently"
    # On Apple Silicon these live in /opt/homebrew/bin, which some login shells
    # leave off PATH.
    set -l gpgconf_bin (command -v gpgconf)
    if test -z "$gpgconf_bin"; and test -x /opt/homebrew/bin/gpgconf
        set gpgconf_bin /opt/homebrew/bin/gpgconf
    end

    if test -n "$gpgconf_bin"
        # gpgconf is idempotent and knows the socket layout GnuPG 2.1+ uses,
        # where the old `eval (gpg-agent --daemon)` handshake and
        # GPG_AGENT_INFO no longer apply.
        $gpgconf_bin --launch gpg-agent >/dev/null 2>&1
    else
        set -l gpg_agent (command -v gpg-agent)
        if test -z "$gpg_agent"; and test -x /opt/homebrew/bin/gpg-agent
            set gpg_agent /opt/homebrew/bin/gpg-agent
        end

        if test -z "$gpg_agent"
            echo "gpg-agent not found" >&2
            return 1
        end

        # `--daemon` with no command prints sh-syntax assignments that fish
        # cannot eval, so there is nothing to capture. Just start it; it exits
        # quietly when an agent is already running.
        $gpg_agent --daemon >/dev/null 2>&1
    end

    # Must be -gx: a bare `set -x` inside a function is function-scoped and
    # would be discarded on return, leaving pinentry with no terminal.
    set -gx GPG_TTY (tty)
end
