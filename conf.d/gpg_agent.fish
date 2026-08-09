# Start gpg-agent for interactive shells and export GPG_TTY.
#
# To opt out of starting the agent automatically:
#     set -U gpg_agent_autostart 0

if status is-interactive
    if not set -q gpg_agent_autostart; or test "$gpg_agent_autostart" != 0
        start_gpg_agent
    end
end
