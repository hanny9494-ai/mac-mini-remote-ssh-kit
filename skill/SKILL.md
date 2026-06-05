# Mac Mini Remote SSH Skill

Use this skill when Jeff wants to connect to the Mac mini from a device outside the local network.

## Goal

Configure a third Apple device so this command works:

```bash
ssh jjjj
```

## Network Assumption

Use Tailscale, not router port forwarding.

Target Mac mini:

- macOS user: `jjjj`
- Tailscale hostname: `mac-mini-jify`
- LAN fallback: `192.168.18.223`

## Procedure

1. Confirm Mac mini has Tailscale installed and is logged in.
2. Confirm the third Apple device has Tailscale installed and is logged into the same tailnet.
3. Run the setup script on the third Apple device:

```bash
curl -fsSL https://raw.githubusercontent.com/hanny9494-ai/mac-mini-remote-ssh-kit/main/scripts/setup-third-mac-ssh.sh | bash
```

4. Test:

```bash
ssh jjjj 'hostname; whoami'
```

Expected output:

```text
jify.lan
jjjj
```

## If SSH Fails

Check in this order:

1. `tailscale status`
2. `tailscale ip -4 mac-mini-jify`
3. `ssh -v jjjj`
4. Confirm the third device public key exists in `/Users/jjjj/.ssh/authorized_keys` on the Mac mini.
5. If MagicDNS is disabled, replace `HostName mac-mini-jify` in `~/.ssh/config` with the Mac mini Tailscale IP.

## Safety Rules

- Do not publish SSH to the open internet.
- Do not recommend router port forwarding first.
- Do not paste private keys into chat.
- Only add public keys to `authorized_keys`.
