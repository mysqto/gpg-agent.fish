function start_gpg_agent  -d "start gpg-agent sliently"
    # find gpg-agent
    # on AppleSilicon, gpg-agent is installed in /opt/homebrew/bin
    set gpg_agent $(which gpg-agent)
    if test -z "$gpg_agent"
        if test -x /opt/homebrew/bin/gpg-agent
            set gpg_agent /opt/homebrew/bin/gpg-agent
        else
            echo "gpg-agent not found"
            return 1
        end
    end
    eval ($gpg_agent --daemon >/dev/null 2>&1)
    set -x GPG_TTY (tty)
end