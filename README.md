# Mac mini Remote SSH Kit

This kit configures a third Apple device so it can SSH into Jeff's Mac mini from outside the local network.

Target result:

```bash
ssh jjjj
```

## Current Target Machine

- Device: Mac mini
- LAN alias already working from Mac Studio: `ssh jify`
- macOS user: `jjjj`
- LAN IP: `192.168.18.223`
- Recommended remote network: Tailscale
- Target Tailscale hostname: `mac-mini-jify`

## Simplest Setup

Do this once on the Mac mini:

1. Install Tailscale.
2. Log in to Tailscale with Jeff's account.
3. Keep Tailscale running.

Do this once on the third Apple device:

```bash
brew install --cask tailscale
open -a Tailscale
```

Log in with the same Tailscale account.

Then run:

```bash
curl -fsSL https://raw.githubusercontent.com/hanny9494-ai/mac-mini-remote-ssh-kit/main/scripts/setup-third-mac-ssh.sh | bash
```

After that:

```bash
ssh jjjj
```

## If MagicDNS Does Not Work

On the third Apple device:

```bash
tailscale status
tailscale ip -4 mac-mini-jify
```

Then edit `~/.ssh/config` and replace:

```sshconfig
HostName mac-mini-jify
```

with:

```sshconfig
HostName <the-tailscale-ip>
```

## SSH Key Requirement

The third Apple device must have a private key that matches one public key in the Mac mini file:

```bash
/Users/jjjj/.ssh/authorized_keys
```

If the third Apple device already uses Jeff's same SSH key, no extra key step is needed.

If it does not have a key yet:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -C "third-mac-to-mac-mini"
```

Then copy the public key:

```bash
cat ~/.ssh/id_ed25519.pub
```

Add that single line to the Mac mini:

```bash
/Users/jjjj/.ssh/authorized_keys
```

## Test Checklist

On the third Apple device:

```bash
tailscale status
ssh -v jjjj 'hostname; whoami'
```

Expected result:

```text
jify.lan
jjjj
```

## Notes

- Do not expose SSH directly to the public internet.
- Do not use router port forwarding unless there is no other option.
- Tailscale is the clean default because it avoids router, NAT, and public IP problems.
- Keep the alias `jify` for LAN access if desired.
- Use alias `jjjj` for remote Tailscale access from third devices.
