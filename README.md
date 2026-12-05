# NextVps

PRoot based VPS egg for Pterodactyl and Reviactyl.

**NextVps Development, Made with Care by Iky.**

## Features

- Distribution and version menu on first start
- Compact console dashboard
- RAM, swap, CPU and disk views based on the server limits
- Automatic SSH and SFTP server
- Optional Cloudflare Tunnel
- Timezone setting
- `autorun.sh` runs on every start
- `amd64` and `arm64`

## Distributions

Ubuntu, Debian, Alpine, Fedora, Kali, Arch, Rocky and Linux Mint.

## Installation

1. Import `egg-nextvps.json` into your panel.
2. Create a server with the NextVps egg.
3. Start the server and choose a distribution and version in the console.

Images are built by GitHub Actions and published to `ghcr.io/ikkysmurfs-coder/nextvps`. The package must be public so Wings can pull it.

## Variables

| Variable | Default | Description |
|---|---|---|
| `SSH_ENABLE` | `true` | Start the SSH server |
| `SSH_PORT` | `2222` | Must match a server allocation |
| `SSH_USER` | `root` | SSH username |
| `SSH_PASSWORD` | empty | SSH stays off while empty |
| `ENABLE_CF_TUNNEL` | `false` | Start Cloudflare Tunnel |
| `CF_TOKEN` | empty | Tunnel token |
| `TIMEZONE` | `Asia/Jakarta` | Server timezone |

## Commands

| Command | Description |
|---|---|
| `help` | Show commands |
| `status` | Server status |
| `history` | Command history |
| `backup` | Create a backup |
| `restore <file>` | Restore a backup |
| `reinstall` | Wipe the server and choose a distribution again |
| `credits` | Show credits |
| `clear`, `cls` | Clear the screen |
| `exit` | Stop the server |

## System views

Typed directly in the console, `free`, `free -h`, `df`, `df -h`, `nproc`, `uptime`, `ps`, `ps aux`, `lscpu`, `uname -a`, `ip a` and `lsblk` show a compact view. The same views work in SSH sessions. Other options, pipes and scripts keep the original output. Use `command <cmd>` for the original output.

## SSH sessions

Logging in over SSH shows the dashboard and opens `bash`, or `sh` on systems without it. `exit` only disconnects the session, and `reinstall` is available only in the panel console.

## Limitations

PRoot is not virtualization. The resource views are adjusted for `free`, `df`, `nproc`, `uptime` and tools that read `/proc/meminfo` or `/proc/cpuinfo`. Other tools may still show host information. Devices such as `/dev/kvm` and `/dev/fuse` are not available.

## Credits

NextVps Development, Made with Care by Iky.

- Telegram: [@ikykalcer](https://t.me/ikykalcer)
- Telegram Channel: https://t.me/ikyhbt
- WhatsApp: @itsmeikii
- WhatsApp Channel 1: https://whatsapp.com/channel/0029VbDvNaOFMqrUkPnyuH0R
- WhatsApp Channel 2: https://whatsapp.com/channel/0029Vb8zd04ATRSwMnD0O842
- GitHub: https://github.com/ikkysmurfs-coder
- Repo: https://github.com/ikkysmurfs-coder/nextvps.git

Based on [ysdragon's VPS Egg](https://github.com/ysdragon/Pterodactyl-VPS-Egg).

**Forking NextVps? Please keep the credits.**

## License

MIT, see [LICENSE](LICENSE).
